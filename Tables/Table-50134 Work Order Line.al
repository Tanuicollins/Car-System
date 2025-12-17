table 50139 "Work Order Line"
{
    DataClassification = ToBeClassified;
    Caption = 'Work Order Line';

    fields
    {
        // Primary Key
        field(1; "Work Order No."; Code[20])
        {
            Caption = 'Work Order No.';
            DataClassification = CustomerContent;
            TableRelation = "Work Order Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }

        // Line Type and Description
        field(3; Type; Option)
        {
            Caption = 'Type';
            OptionMembers = " ","Labor","Part","Outside Service","Miscellaneous","Comment","Subcontract";
            OptionCaption = ' ,Labor,Part,Outside Service,Miscellaneous,Comment,Subcontract';
            DataClassification = CustomerContent;
        }

        field(5; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(6; "Detailed Description"; Text[2048])
        {
            Caption = 'Detailed Description';
            DataClassification = CustomerContent;
        }

        // Quantity and Unit
        field(7; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(10; "Unit Price"; Decimal)
        {
            Caption = 'Unit Price';
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            MinValue = 0;
        }
        field(13; "Resource No."; Code[20])
        {
            Caption = 'Resource No.';
            DataClassification = CustomerContent;
            TableRelation = Resource;
        }
        field(14; "Expected Hours"; Decimal)
        {
            Caption = 'Expected Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            MinValue = 0;
        }
        field(15; "Actual Hours"; Decimal)
        {
            Caption = 'Actual Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
            MinValue = 0;
        }
        field(16; "Start Date"; Date)
        {
            Caption = 'Start Date';
            DataClassification = CustomerContent;
        }
        field(17; "Start Time"; Time)
        {
            Caption = 'Start Time';
            DataClassification = CustomerContent;
        }
        field(18; "End Date"; Date)
        {
            Caption = 'End Date';
            DataClassification = CustomerContent;
        }
        field(19; "End Time"; Time)
        {
            Caption = 'End Time';
            DataClassification = CustomerContent;
        }



        field(23; "Serial No."; Code[50])
        {
            Caption = 'Serial No.';
            DataClassification = CustomerContent;
        }
        field(24; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
            DataClassification = CustomerContent;
        }

        // Status and Tracking
        field(25; Completed; Boolean)
        {
            Caption = 'Completed';
            DataClassification = CustomerContent;
        }
        field(26; "Completed By"; Code[50])
        {
            Caption = 'Completed By';
            DataClassification = CustomerContent;
            TableRelation = "User Setup";
            Editable = false;
        }
        field(27; "Completion Date"; Date)
        {
            Caption = 'Completion Date';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(28; "Completion Time"; Time)
        {
            Caption = 'Completion Time';
            DataClassification = CustomerContent;
            Editable = false;
        }

        // Vendor/Subcontract
        field(29; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            DataClassification = CustomerContent;
            TableRelation = Vendor;
        }
        field(30; "Vendor Invoice No."; Code[20])
        {
            Caption = 'Vendor Invoice No.';
            DataClassification = CustomerContent;
        }

        // Warranty Information
        field(31; "Warranty Claim"; Boolean)
        {
            Caption = 'Warranty Claim';
            DataClassification = CustomerContent;
        }
        field(32; "Warranty No."; Code[20])
        {
            Caption = 'Warranty No.';
            DataClassification = CustomerContent;
        }

        // Additional Information
        field(33; "Reason Code"; Code[10])
        {
            Caption = 'Reason Code';
            DataClassification = CustomerContent;
            TableRelation = "Reason Code";
        }
        field(34; "Estimated vs Actual"; Option)
        {
            Caption = 'Estimated vs Actual';
            OptionMembers = " ","Estimated","Actual";
            OptionCaption = ' ,Estimated,Actual';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Work Order No.", "Line No.")
        {
            Clustered = true;
        }
        key(ByType; Type)
        {
        }
        key(ByResource; "Resource No.", Completed)
        {
        }

    }

    trigger OnInsert()
    begin
        // Set default values
        if "Line No." = 0 then
            "Line No." := GetNextLineNo();
    end;

    trigger OnModify()
    begin

        UpdateHeaderCompletion();
    end;

    local procedure GetNextLineNo(): Integer
    var
        WorkOrderLine: Record "Work Order Line";
    begin
        WorkOrderLine.SetRange("Work Order No.", "Work Order No.");
        if WorkOrderLine.FindLast() then
            exit(WorkOrderLine."Line No." + 10000);

        exit(10000);
    end;


    local procedure UpdateHeaderCompletion()
    var
        WorkOrderHeader: Record "Work Order Header";
    begin
        if WorkOrderHeader.Get("Work Order No.") then begin
            // WorkOrderHeader.UpdateCompletionPercentage();
            WorkOrderHeader.Modify();
        end;
    end;
}