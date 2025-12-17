table 50111 vehicle
{
    DataClassification = ToBeClassified;
    Caption = 'vehicle';
    DrillDownPageId = "Vehicle List";
    LookupPageId = "Vehicle List";

    fields
    {
        field(1; "No."; code[50])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(2; "Description"; Text[50])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;

        }
        field(3; "License Plate"; Code[50])
        {
            Caption = 'License Plate';
            DataClassification = ToBeClassified;
        }
        field(4; "Make"; Text[50])
        {
            Caption = 'Make';
            DataClassification = ToBeClassified;
        }
        field(5; "Cost"; Decimal)
        {
            Caption = 'Cost';
            DataClassification = ToBeClassified;
        }

        field(7; "VIN"; Code[30])
        {
            Caption = 'VIN';
            DataClassification = CustomerContent;
        }
        field(8; "operator"; Code[50])
        {
            Caption = 'Operator';
            DataClassification = ToBeClassified;
            TableRelation = Employee;
        }
        field(9; "Battery Voltage"; Decimal)
        {
            Caption = 'Battery Voltage (V)';
            DataClassification = ToBeClassified;
            DecimalPlaces = 1 : 1;
            MinValue = 0;
            MaxValue = 48;
        }
        field(10; "Brake System"; Option)
        {
            Caption = 'Brake System';
            DataClassification = ToBeClassified;
            OptionMembers = "","Hydraulic","Air","Electric","Regenarative","Other";
            OptionCaption = ' ,Hydraulic,Air,Electric,Regenerative,Other';
        }
        field(11; "CreatedBy"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(12; "Current Meter"; Decimal)
        {
            Caption = 'Current Meter (km/h)';
            DataClassification = ToBeClassified;

        }
        field(13; "Engine Oil"; Option)
        {
            Caption = 'Current Meter (km/h)';
            DataClassification = ToBeClassified;
            OptionMembers = "","Synthetic","Other";
        }
        field(14; "Lincense Plate"; Code[50])
        {
            Caption = 'Battery Voltage';
            DataClassification = ToBeClassified;
        }

        field(16; "Max Payload"; Code[50])
        {
            Caption = 'Max Payload (kg)';
            DataClassification = ToBeClassified;
        }
        field(17; "Meter Entry Date"; Date)
        {
            Caption = 'Meter Entry Date';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                if "Meter Entry Date" > Today() then Error('Meter entry date cannot be in the future.');
            end;
        }
        field(18; "Linked Equipment"; Code[50])
        {
            Caption = 'Linked Equipment';
            DataClassification = ToBeClassified;
        }
        field(20; "Rear Left Pressure"; Decimal)
        {
            Caption = 'Left rear Pressure';
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 150;
        }
        field(19; "status"; Option)
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            Editable = false;
            OptionMembers = "Draft","Active","Inactive","In Maintenance","Out of Service","Sold";
            OptionCaption = 'Draft,Active,Inactive,In Maintenance,Out of Service,Sold';
        }
        field(21; "Fuel Type"; Option)
        {
            Caption = 'Fuel Type';
            DataClassification = ToBeClassified;
            OptionMembers = "","Diesel","Electric","Hybrid";
            OptionCaption = ' ,Gasoline,Diesel,Electric,Hybrid';
        }
        field(22; "Color"; Text[30])
        {
            Caption = 'Color';
            DataClassification = CustomerContent;
        }
        field(23; "Registration Date"; Date)
        {
            Caption = 'Registration Date';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(24; "Insurance Expiry"; Date)
        {
            Caption = 'Insurance Expiry Date';
            DataClassification = CustomerContent;
        }
        field(25; "Last Service Date"; Date)
        {
            Caption = 'Last Service Date';
            DataClassification = CustomerContent;

        }
        field(26; "Next Service Date"; Date)
        {
            Caption = 'Next Service Date';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                if "Next Service Date" < Today() then
                    Error('Next Service date cannot be in the Past.');
            end;

        }
    }
    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Lincense; "Lincense Plate")
        {
        }
        key(status; status)
        {
        }
        key(make; Make)
        {
        }
        key(NextService; "Next Service Date")
        {
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "No.", Description, "License Plate", Make, Cost)
        {
        }
    }
    var
        myInt: Page "Item Card";

    trigger OnInsert()
    var
        NoSeriesMgt: Codeunit "No. Series";
        HumanRes: Record "Pharmacy Setup";
    begin
        CreatedBy := userid();
        "Registration Date" := Today();
        if "No." = '' then HumanRes.Get();
        HumanRes.TestField(Number);
        Rec."No." := NoSeriesMgt.GetNextNo(HumanRes.Number, 0D, true)
    end;

    procedure Submit()
    begin
        if Rec.status = Rec.status::Draft then begin
            TestField("License Plate");
            TestField(VIN);
            TestField(Make);
            TestField(operator);

            Status := Status::Active;
            Modify(true);

        end;
    end;
}


