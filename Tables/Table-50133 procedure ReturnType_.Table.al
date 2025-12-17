table 50133 "procedure ReturnT"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; No; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(2; "TotalVendor"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Vendor Ledger Entry".Amount where("Vendor No." = field(vendorNo)));
        }
        field(3; "vendorNo"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; No)
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        // Add changes to field groups here
    }
    var
        myInt: Integer;
        sales: Page "Sales Order";

    trigger OnInsert()
    var
        noseries: Codeunit "No. Series";
        record: Record "procedure ReturnType";
    begin
    end;

    trigger OnModify()
    begin
    end;

    trigger OnDelete()
    begin
    end;

    trigger OnRename()
    begin
    end;

    local procedure IsValidAmount(Amount: Decimal): Boolean
    begin
        if Amount > 0 then exit(true);
        exit(false);
    end;

    procedure IsValid(Amount: Decimal; Total: Decimal): Boolean
    begin
        if (Amount > 0) and (total > 3) then exit(true);
        exit(false);
    end;

    local procedure valid()
    var
        Ok: Boolean;
    begin
        Ok := IsValid(500, 2);
        if Ok then
            Message('Amount is valid')
        else
            Message('Amount is NOT valid');
    end;

    procedure MyProcedure()
    var
        customer: Record Customer;
    begin
        customer.get('N077');
        customer."Name 2" := 'Richard Roe';
        customer.Modify();
        customer.SetRange("Salesperson Code", 'Ps', 'Ps');
        customer.ModifyAll("Salesperson Code", 'JR');

        customer."No." := '4712';
        customer.Delete()



    end;
}
