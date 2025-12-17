table 50103 "Car Order"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "NO"; Code[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;

        }
        field(8; "Customer No"; Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = Customer where("Is carbuyer" = const(true));
            trigger OnValidate()
            var
                customer: Record Customer;
            begin
                if "Customer No" <> '' then
                    if customer.get("Customer No") then begin
                        "Customer Name" := customer.Name;
                        Contact := customer."Phone No.";
                        "Order date" := Today();

                    end;



            end;

        }

        field(2; "Customer Name"; Text[50])
        {
            DataClassification = ToBeClassified;

        }
        field(3; "Contact"; Text[50])
        {
            DataClassification = ToBeClassified;

        }
        field(4; "Document Date"; Date)
        {
            DataClassification = ToBeClassified;

        }
        field(5; "Posting Date"; Date)
        {
            DataClassification = ToBeClassified;

        }
        field(6; "Order date"; Date)
        {
            DataClassification = ToBeClassified;

        }
        field(7; "status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Open,Release,Pending;
            Editable = false;

        }
        field(9; "Posted"; Boolean)
        {
            DataClassification = ToBeClassified;

        }
        field(10; "Balance"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
    }

    keys
    {
        key(Key1; NO)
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

        NoSeriesMgt: Codeunit "No. Series";
        HumanRes: Record "Sales & Receivables Setup";
    begin
        // "Created Date Time" := CurrentDateTime;
        // "Created By" := UserId;
        // "Open Date" := Today;


        if NO = '' then
            HumanRes.Get();
        HumanRes.TestField(No);

        Rec.NO := NoSeriesMgt.GetNextNo(HumanRes."No", 0D, true)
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