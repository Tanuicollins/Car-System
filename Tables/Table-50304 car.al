table 50116 "CarCustomers"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No"; Code[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'No.';
            Editable = false;


        }
        field(2; Name; Text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'name';


        }
        field(3; Gender; Option)
        {
            Caption = 'Gender';
            DataClassification = CustomerContent;
            OptionMembers = "",Male,Female,Other;
            OptionCaption = ',Male,Female,Other';
        }
        field(4; "Date of Birth"; Date)
        {
            Caption = 'Date of Birth';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                if "Date of Birth" > Today then
                    FieldError("Date of Birth", 'Date of birth cannot be in the future');
            end;


        }
        field(5; "Email1"; Text[50])
        {
            Caption = 'Email';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                mailManagement: Codeunit "Mail Management";
            begin
                if Email1 <> '' then
                    mailManagement.CheckValidEmailAddress(Email1)

            end;


        }
        field(6; "Address"; Text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Address';


        }
        field(8; "National ID"; Code[50])
        {
            Caption = 'National ID';
            DataClassification = CustomerContent;
            Numeric = true;
            trigger OnValidate()
            begin
                if StrLen("National ID") < 7 then
                    FieldError("National ID", 'National ID is not Valid');
            end;


        }

        field(9; "Registration Date"; Date)
        {
            Caption = 'Registration Date';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(10; "Created By"; code[50])
        {
            Caption = 'Registration Date';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(11; "Creation DateTime"; DateTime)
        {
            Caption = 'Creation DateTime';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(50111; "Post Code"; Code[30])
        {
            Caption = 'Post Code';
            DataClassification = CustomerContent;
            Numeric = true;
        }

        field(50122; "Emergency Contact Address"; Text[100])
        {
            Caption = 'Contact Address';
            DataClassification = ToBeClassified;
        }
        field(19; "status"; Option)
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            Editable = false;
            OptionMembers = "Draft","Active","Inactive";
            OptionCaption = 'Draft,Active,Inactive,In Maintenance,Out of Service,Sold';
        }





    }

    keys
    {
        key(Key1; "No")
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

    local procedure ValidateNationalID()
    var
        i: Integer;
    begin

    end;

    trigger OnInsert()
    var
        Noseries: Codeunit "No. Series";
        Human: Record "Sales & Receivables Setup";
    begin
        if "No" = '' then
            Human.Get();

        human.TestField(No);
        "No" := Noseries.GetNextNo(Human.No, 0D, true);
        "Created By" := UserId;
        "Registration Date" := Today;
        "Creation DateTime" := CurrentDateTime;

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