codeunit 50101 "Payment Management"
{
    trigger OnRun()
    begin
    end;

    procedure InvoicePosting1(var CarOrder: Record "Car Order")
    var
        Studsetup: Record "Pharmacy Setup";
        GlBatch: Record "Gen. Journal Batch";
        Gln: Record "Gen. Journal Line";
        StudInvLines: Record "Car Order Line";
        Student: Record Customer;
        GenJnlPost: Codeunit "Gen. Jnl.-Post";
        GenJnlTemplate: Record "Gen. Journal Template";
        Window: Dialog;
        NextLineNo: Integer;
        TotalAmount: Decimal;
        InvText001: Label 'Are you sure you want to post Invoice %1?';
        Massage2: Label 'The Invoice %1 has been Posted Successfully!';
    begin
        with CarOrder do begin
            if not Confirm(InvText001, false, "No") then
                exit;

            if Posted then
                Error('Invoice is already posted');

            Studsetup.Get();
            Studsetup.TestField("Journal Batch");
            Studsetup.TestField("Journal Template");

            // Check if template allows posting
            GenJnlTemplate.Get(Studsetup."Journal Template");
            if GenJnlTemplate.Recurring then
                Error('Cannot post to recurring journal template %1', Studsetup."Journal Template");

            GlBatch.Reset();
            GlBatch.SetRange("Journal Template Name", Studsetup."Journal Template");
            GlBatch.SetRange(Name, Studsetup."Journal Batch");

            if not GlBatch.FindFirst() then begin
                GlBatch.Init();
                GlBatch."Journal Template Name" := Studsetup."Journal Template";
                GlBatch.Name := Studsetup."Journal Batch";
                GlBatch.Description := 'Car Order Posting';
                GlBatch.Insert();
            end;

            // Clear existing lines in the batch for this document
            Gln.Reset();
            Gln.SetRange("Journal Template Name", GlBatch."Journal Template Name");
            Gln.SetRange("Journal Batch Name", GlBatch.Name);
            Gln.SetRange("Document No.", "No");
            if not Gln.IsEmpty() then
                Gln.DeleteAll();

            // Show progress window
            Window.Open('Posting invoice #1############');

            // Process Car Order Lines
            StudInvLines.Reset();
            StudInvLines.SetRange("Document No.", "No");

            // Get next available line number
            NextLineNo := GetNextLineNo(GlBatch."Journal Template Name", GlBatch.Name);
            TotalAmount := 0;

            if StudInvLines.FindSet() then begin
                repeat
                    Window.Update(1, StrSubstNo('Processing line %1', StudInvLines.LineNo));

                    // Calculate total amount for this line
                    TotalAmount := TotalAmount + Round(StudInvLines."Unit Price");

                until StudInvLines.Next() = 0;

                // Now create the journal lines
                // First line: Debit Customer (Accounts Receivable)
                Gln.Init();
                Gln."Journal Template Name" := GlBatch."Journal Template Name";
                Gln."Journal Batch Name" := GlBatch.Name;
                Gln."Line No." := NextLineNo;
                Gln."Document Type" := Gln."Document Type"::Invoice;
                Gln."Account Type" := Gln."Account Type"::Customer;
                Gln."Account No." := "Customer No";
                Gln."Posting Date" := "Posting Date";
                Gln."Document No." := "No";
                Gln.Description := StrSubstNo('Invoice for Order %1', "No");
                Gln.Amount := TotalAmount; // Positive for debit (Customer owes us)
                Gln.Validate(Amount);

                if Studsetup."Source Code" <> '' then
                    Gln."Source Code" := Studsetup."Source Code";

                Gln.Insert(true);

                // Second line: Credit Service Revenue G/L Account
                NextLineNo := NextLineNo + 10000;
                Gln.Init();
                Gln."Journal Template Name" := GlBatch."Journal Template Name";
                Gln."Journal Batch Name" := GlBatch.Name;
                Gln."Line No." := NextLineNo;
                Gln."Document Type" := Gln."Document Type"::Invoice;
                Gln."Account Type" := Gln."Account Type"::"G/L Account";
                Gln."Account No." := Studsetup."Service G/L Account";
                Gln."Posting Date" := "Posting Date";
                Gln."Document No." := "No";
                Gln.Description := StrSubstNo('Revenue for Invoice %1', "No");
                Gln.Amount := -TotalAmount; // Negative for credit (Revenue increase)
                Gln.Validate(Amount);

                if Studsetup."Source Code" <> '' then
                    Gln."Source Code" := Studsetup."Source Code";

                Gln.Insert(true);
            end;

            Window.Close();

            // Post the journal lines
            Gln.Reset();
            Gln.SetRange("Journal Template Name", GlBatch."Journal Template Name");
            Gln.SetRange("Journal Batch Name", GlBatch.Name);
            Gln.SetRange("Document No.", "No");

            if Gln.FindSet() then begin
                // Post the journal lines
                GenJnlPost.Run(Gln);
            end;

            // Mark invoice as posted
            Posted := true;
            Status := Status::Release;
            Modify(true);

            // Update customer balance
            if Student.Get("Customer No") then begin
                Student.CalcFields("Balance (LCY)");
                Balance := Student."Balance (LCY)";
                Modify();
            end;

            Message(Massage2, "No");
        end;
    end;

    local procedure GetNextLineNo(TemplateName: Code[10]; BatchName: Code[10]): Integer
    var
        GenJnlLine: Record "Gen. Journal Line";
    begin
        GenJnlLine.Reset();
        GenJnlLine.SetRange("Journal Template Name", TemplateName);
        GenJnlLine.SetRange("Journal Batch Name", BatchName);

        if GenJnlLine.FindLast() then
            exit(GenJnlLine."Line No." + 10000)
        else
            exit(10000); // Start from 10000 if no lines exist
    end;

    procedure PreviewInvoice(var CarOrder: Record "Car Order")
    var
        GenJnlPost: Codeunit "Gen. Jnl.-Post";
        TempGenJnlLine: Record "Gen. Journal Line" temporary;
    begin
        // This method allows previewing the posting
        CreateJournalLines(CarOrder, TempGenJnlLine);
        GenJnlPost.Preview(TempGenJnlLine);
    end;

    local procedure CreateJournalLines(CarOrder: Record "Car Order"; var GenJnlLine: Record "Gen. Journal Line")
    var
        Studsetup: Record "Pharmacy Setup";
        StudInvLines: Record "Car Order Line";
        LinNo: Integer;
        TotalAmount: Decimal;
    begin
        Studsetup.Get();

        StudInvLines.Reset();
        StudInvLines.SetRange("Document No.", CarOrder."No");
        TotalAmount := 0;

        if StudInvLines.FindSet() then
            repeat
                TotalAmount := TotalAmount + Round(StudInvLines."Unit Price");
            until StudInvLines.Next() = 0;

        if TotalAmount <> 0 then begin
            LinNo := 10000;

            // DEBIT entry (Customer)
            GenJnlLine.Init();
            GenJnlLine."Line No." := LinNo;
            GenJnlLine."Document Type" := GenJnlLine."Document Type"::Invoice;
            GenJnlLine."Account Type" := GenJnlLine."Account Type"::Customer;
            GenJnlLine."Account No." := CarOrder."Customer No";
            GenJnlLine."Posting Date" := CarOrder."Posting Date";
            GenJnlLine."Document No." := CarOrder."No";
            GenJnlLine.Description := StrSubstNo('Invoice for Order %1', CarOrder."No");
            GenJnlLine.Amount := TotalAmount;
            GenJnlLine.Insert();

            LinNo := LinNo + 10000;

            // CREDIT entry (G/L Account)
            GenJnlLine.Init();
            GenJnlLine."Line No." := LinNo;
            GenJnlLine."Document Type" := GenJnlLine."Document Type"::Invoice;
            GenJnlLine."Account Type" := GenJnlLine."Account Type"::"G/L Account";
            GenJnlLine."Account No." := Studsetup."Service G/L Account";
            GenJnlLine."Posting Date" := CarOrder."Posting Date";
            GenJnlLine."Document No." := CarOrder."No";
            GenJnlLine.Description := StrSubstNo('Revenue for Invoice %1', CarOrder."No");
            GenJnlLine.Amount := -TotalAmount;
            GenJnlLine.Insert();
        end;
    end;

    // Integration Events for extensibility
    [IntegrationEvent(false, false)]
    local procedure OnBeforeInvoicePosting(var CarOrder: Record "Car Order"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInvoicePosting(var CarOrder: Record "Car Order")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateJournalLines(var CarOrder: Record "Car Order"; var GenJnlLine: Record "Gen. Journal Line"; var IsHandled: Boolean)
    begin
    end;
}