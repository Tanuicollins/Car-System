table 50109 "Car Order Line"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Type; Enum "Car Line Type")
        {
            DataClassification = ToBeClassified;

        }

        field(2; "No"; Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = vehicle;
            trigger OnValidate()
            var
                carline: Record "Car Order Line";
                vehicle: Record Vehicle;
            begin
                if "No" <> '' then begin
                    if vehicle.Get("No") then begin
                        "Description" := vehicle.Description;
                        "Unit Price" := vehicle.Cost;
                    end;
                end;
            end;

        }
        field(3; "Description"; Text[50])
        {
            DataClassification = ToBeClassified;

        }
        field(4; "Location Code"; Text[50])
        {
            DataClassification = ToBeClassified;

        }
        field(5; "Quantity"; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(6; "Unit Price"; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(7; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the document number.';
            TableRelation = "Car Order".NO;
        }
        field(8; "LineNo"; Integer)
        {
            DataClassification = ToBeClassified;

        }
    }

    keys
    {
        key(PK; "Document No.", "LineNo")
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

    trigger OnInsert()
    var
        carline: Record "Car Order Line";
    begin
        if "LineNo" = 0 then
            "LineNo" := GetLineNo();
    end;

    procedure GetLineNo(): Integer;
    var
        carline: Record "Car Order Line";
    begin
        carline.SetRange("Document No.", "Document No.");
        if carline.FindLast() then
            exit(carline.LineNo + 10000)

        else
            exit(10000);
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
}