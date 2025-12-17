tableextension 50115 "Customer Table Ext" extends Customer
{
    fields
    {
        field(50400; "No"; Code[20])
        {
            Caption = 'No.';
            TableRelation = CarCustomers;
            DataClassification = CustomerContent;
        }
        field(50401; "Is Carbuyer"; Boolean)
        {
            Caption = 'Is Patient';
            DataClassification = CustomerContent;
        }
        field(50402; "National ID No."; Text[20])
        {
            Caption = 'National ID No.';
            DataClassification = CustomerContent;
        }
        field(50403; "Date of Birth"; Date)
        {
            Caption = 'Date of Birth';
            DataClassification = CustomerContent;
        }
        field(50404; Gender; Option)
        {
            Caption = 'Gender';
            DataClassification = CustomerContent;
            OptionMembers = Male,Female;
        }

    }
}