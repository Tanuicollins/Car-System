table 50122 "Inspection Header"
{
    DataClassification = ToBeClassified;
    Caption = 'Inspection Header';
    DrillDownPageId = "Inspection List";
    LookupPageId = "Inspection List";

    fields
    {
        field(1; "Inspection No."; Code[20])
        {
            Caption = 'Inspection No.';
            DataClassification = CustomerContent;
        }


        field(2; "Vehicle No."; Code[20])
        {
            Caption = 'Vehicle No.';
            DataClassification = CustomerContent;
            TableRelation = Vehicle;
            NotBlank = true;
        }
        field(3; "Inspection Date"; Date)
        {
            Caption = 'Inspection Date';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(4; "Inspection Time"; Time)
        {
            Caption = 'Inspection Time';
            DataClassification = CustomerContent;
            Editable = false;
        }



        field(6; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = "Open","In Progress","Completed","Failed","Cancelled";
            OptionCaption = 'Open,In Progress,Completed,Failed,Cancelled';
            DataClassification = CustomerContent;
            Editable = false;
        }

        // Inspector Details

        field(8; "Inspector Name"; Text[100])
        {
            Caption = 'Inspector Name';
            DataClassification = CustomerContent;
        }

        // Location & Conditions
        field(9; "Location Code"; Code[20])
        {
            Caption = 'Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location; // Standard BC table
        }
        field(10; "Odometer Reading"; Integer)
        {
            Caption = 'Odometer Reading (km)';
            DataClassification = CustomerContent;
            MinValue = 0;
        }

        // Results
        field(11; "Total Items"; Integer)
        {
            Caption = 'Total Items';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(12; "Items Passed"; Integer)
        {
            Caption = 'Items Passed';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(13; "Items Failed"; Integer)
        {
            Caption = 'Items Failed';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(14; "Critical Failures"; Integer)
        {
            Caption = 'Critical Failures';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(15; "Valid Until Date"; Date)
        {
            Caption = 'Valid Until Date';
            DataClassification = CustomerContent;
            Editable = false;
        }

        // Approval
        field(16; "Approved By"; Code[50])
        {
            Caption = 'Approved By';
            DataClassification = CustomerContent;
        }
        field(17; "Approval Date"; Date)
        {
            Caption = 'Approval Date';
            DataClassification = CustomerContent;
        }


        field(19; "Signature Attachment"; Boolean)
        {
            Caption = 'Has Signature';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(20; "Overall Comments"; Text[2048])
        {
            Caption = 'Overall Comments';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Inspection No.")
        {
            Clustered = true;
        }
        key(ByVehicle; "Vehicle No.", "Inspection Date")
        {
        }
        key(ByStatus; Status, "Inspection Date")
        {
        }
        key(ByValidUntil; "Valid Until Date")
        {
        }
    }

    trigger OnInsert()
    var
        NoSeriesMgt: Codeunit "No. Series";
        HumanRes: Record "Pharmacy Setup";
    begin
        "Inspection Time" := Time();
        if "Inspection No." = ''
         then
            HumanRes.Get();
        HumanRes.TestField(NoS);
        Rec."Inspection No." := NoSeriesMgt.GetNextNo(HumanRes.NoS, 0D, true);

    end;



}