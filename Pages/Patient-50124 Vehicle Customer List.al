page 50124 "Vehicle Customer List"
{
    PageType = List;
    ApplicationArea = All;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    UsageCategory = Lists;
    SourceTable = Customer;
    SourceTableView = where("Is carbuyer" = const(true));
    Caption = 'Vehicle Customers';
    CardPageId = "Vehicle Customer Card";


    layout
    {
        area(Content)
        {
            repeater(Patients)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Customer Number for Patient';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }

                field("E-Mail"; Rec."E-Mail")
                {
                    ApplicationArea = All;
                }

                field("National ID No."; Rec."National ID No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'National Identification Number';
                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    ApplicationArea = All;
                }
                field(Gender; Rec.Gender)
                {
                    ApplicationArea = All;
                }

                field("Balance (LCY)"; Rec."Balance (LCY)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Outstanding medical bills amount';


                }
            }
        }

    }



    trigger OnOpenPage()
    begin

    end;

    var


    trigger OnAfterGetRecord()
    begin

    end;
}