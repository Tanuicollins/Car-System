table 50134 "Service Type"
{
    DataClassification = ToBeClassified;
    Caption = 'Service Type';
    
    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            DataClassification = CustomerContent;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(3; Category; Option)
        {
            Caption = 'Category';
            OptionMembers = "Preventive","Repair","Inspection","Tire","Other";
            OptionCaption = 'Preventive,Repair,Inspection,Tire,Other';
            DataClassification = CustomerContent;
        }
        field(4; "Default Interval"; Integer)
        {
            Caption = 'Default Interval (km)';
            Description = 'Suggested distance interval for this service type.';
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