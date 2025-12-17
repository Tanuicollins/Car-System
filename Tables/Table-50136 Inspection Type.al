table 50120 "Inspection Type"
{
    DataClassification = ToBeClassified;
    Caption = 'Inspection Type';
    
    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            DataClassification = CustomerContent;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(3; Frequency; Option)
        {
            Caption = 'Frequency';
            OptionMembers = "Ad-Hoc","Daily","Weekly","Monthly","Quarterly","Annual";
            OptionCaption = 'Ad-Hoc,Daily,Weekly,Monthly,Quarterly,Annual';
            DataClassification = CustomerContent;
        }
        field(4; "Mandatory"; Boolean)
        {
            Caption = 'Mandatory';
            DataClassification = CustomerContent;
        }
        field(5; "Default Inspector Role"; Code[20])
        {
            Caption = 'Default Inspector Role';
            DataClassification = CustomerContent;
            // TableRelation = "Inspector Role"; // Optional custom table
        }
        field(6; "Valid for Days"; Integer)
        {
            Caption = 'Valid for (Days)';
            Description = 'How many days the inspection is considered valid';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}