table 50145 "Work Order Header"
{
    DataClassification = ToBeClassified;
    Caption = 'Work Order Header';
    DrillDownPageId = "Work Order List";
    LookupPageId = "Work Order List";

    fields
    {
        // Primary Key
        field(1; "Noo"; Code[20])
        {
            Caption = 'No.';
            DataClassification = CustomerContent;
        }

        // Basic Information
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(3; "Vehicle No."; Code[20])
        {
            Caption = 'Vehicle No.';
            DataClassification = CustomerContent;
            TableRelation = Vehicle;
            NotBlank = true;
        }
        field(4; "Work Order Type"; Code[10])
        {
            Caption = 'Work Order Type';
            DataClassification = CustomerContent;

        }

        // Dates and Timing
        field(5; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(6; "Creation Time"; Time)
        {
            Caption = 'Creation Time';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(7; "Requested Start Date"; Date)
        {
            Caption = 'Requested Start Date';
            DataClassification = CustomerContent;
        }

        field(13; Status; Code[10])
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            // TableRelation = "Work Order Status";
        }
        field(14; Priority; Code[10])
        {
            Caption = 'Priority';
            DataClassification = CustomerContent;
            // TableRelation = "Work Order Priority";
        }

        // Personnel
        field(15; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = CustomerContent;
            TableRelation = "User Setup";
            Editable = false;
        }



        // Reference Information

        field(22; "Inspection No."; Code[20])
        {
            Caption = 'Inspection No.';
            DataClassification = CustomerContent;
            TableRelation = "Inspection Header";
        }






    }

    keys
    {
        key(PK; "Noo")
        {
            Clustered = true;
        }
        key(ByVehicle; "Vehicle No.", "Creation Date")
        {
        }
        key(ByStatus; Status, "Creation Date")
        {
        }
        key(ByPriority; Priority, "Creation Date")
        {
        }
        key(ByAssignedTo; Status)
        {
        }
        key(ByDates; "Requested Start Date")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Noo", Description, "Vehicle No.", Status, Priority)
        {
        }
    }

    trigger OnInsert()
    var
        Pharmacy: Record "Pharmacy Setup";
        NoSeriesMgt: Codeunit "No. Series";
    begin

        if Noo = '' then
            Pharmacy.Get();
        Pharmacy.TestField(Noo);

        Rec.Noo := NoSeriesMgt.GetNextNo(Pharmacy."Noo", 0D, true)

    end;

    trigger OnModify()
    begin
        // Recalculate completion percentage

    end;

    local procedure GetNextWorkOrderNo(): Code[20]
    begin
        // Implement number series logic here
        exit('WO' + Format(Today, 0, '<Year4><Month,2>') + '-' +
             Format(GetLastWorkOrderNo() + 1, 0, '<Integer,5>'));
    end;

    local procedure GetLastWorkOrderNo(): Integer
    var
        WorkOrderHeader: Record "Work Order Header";
    begin
        WorkOrderHeader.SetFilter("Noo", 'WO' + Format(Today, 0, '<Year4><Month,2>') + '*');
        if WorkOrderHeader.FindLast() then
            // exit(StrToInt(CopyStr(WorkOrderHeader."No.", StrLen('WO' + Format(Today, 0, '<Year4><Month,2>') + '-') + 1)));

            exit(0);
    end;

}