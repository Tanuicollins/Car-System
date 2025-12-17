table 50123 "Inspection Line"
{
    DataClassification = ToBeClassified;
    Caption = 'Inspection Line';

    fields
    {
        field(1; "Inspection No."; Code[20])
        {
            Caption = 'Inspection No.';
            DataClassification = CustomerContent;
            TableRelation = "Inspection Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }
        field(3; "Checklist Item"; Text[250])
        {
            Caption = 'Checklist Item';
            DataClassification = CustomerContent;
        }
        field(4; Category; Option)
        {
            Caption = 'Category';
            OptionMembers = "","Exterior","Interior","Engine","Tires","Lights","Safety","Documentation","Other";
            OptionCaption = 'Exterior,Interior,Engine,Tires,Lights,Safety,Documentation,Other';
            DataClassification = CustomerContent;
        }
        field(5; "Critical Item"; Boolean)
        {
            Caption = 'Critical Item';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(6; Result; Option)
        {
            Caption = 'Result';
            OptionMembers = " ","Pass","Fail","N/A";
            OptionCaption = ' ,Pass,Fail,N/A';
            DataClassification = CustomerContent;
        }
        field(7; Notes; Text[500])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
        }

        field(9; "Requires Follow-up"; Boolean)
        {
            Caption = 'Requires Follow-up';
            DataClassification = CustomerContent;
        }

    }

    keys
    {
        key(PK; "Inspection No.", "Line No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    var
        InspectionHeader: Record "Inspection Header";
    begin

        if "Line No." = 0 then
            "Line No." := GetLineNo();

    end;



    procedure GetLineNo(): Integer;
    var
        Inspection: Record "Inspection Line";
    begin
        Inspection.SetRange("Inspection No.", "Inspection No.");
        if Inspection.FindLast() then
            exit(Inspection."Line No." + 10000)

        else
            exit(10000);
    end;

    trigger OnModify()
    begin

    end;


}