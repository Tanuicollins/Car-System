table 50137 "Inspection Checklist"
{
    DataClassification = ToBeClassified;
    Caption = 'Inspection Checklist';

    fields
    {
        field(1; "Inspection Type Code"; Code[20])
        {
            Caption = 'Inspection Type Code';
            DataClassification = CustomerContent;
            TableRelation = "Inspection Type";
        }
        field(2; "InspectNo"; Code[50])
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }
        field(3; Description; Text[250])
        {
            Caption = 'Checklist Item';
            DataClassification = CustomerContent;
        }
        field(4; Category; Option)
        {
            Caption = 'Category';
            OptionMembers = "Exterior","Interior","Engine","Tires","Lights","Safety","Documentation","Other";
            OptionCaption = 'Exterior,Interior,Engine,Tires,Lights,Safety,Documentation,Other';
            DataClassification = CustomerContent;
        }
        field(5; "Critical Item"; Boolean)
        {
            Caption = 'Critical Item';
            Description = 'If this item fails, the whole inspection fails';
            DataClassification = CustomerContent;
        }
        field(6; "Pass Criteria"; Text[500])
        {
            Caption = 'Pass Criteria';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Inspection Type Code", InspectNo)
        {
            Clustered = true;

        }
    }
    trigger OnInsert()
    var
        Pharmacy: Record "Pharmacy Setup";
        NoSeriesMgt: Codeunit "No. Series";
    begin
        if InspectNo = '' then
            Pharmacy.Get();
        Pharmacy.TestField(Inspection);

        Rec.InspectNo := NoSeriesMgt.GetNextNo(Pharmacy.Inspection, 0D, true)

    end;
}
