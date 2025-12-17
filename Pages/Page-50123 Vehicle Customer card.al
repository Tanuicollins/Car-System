page 50121 "Vehicle Customer Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = Customer;
    Caption = ' Customer Card';
    // InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    DelayedInsert = true;
    PromotedActionCategories = 'New,Process,Reports,NewDocument,Payment ';


    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Customer Number for Patient';
                    ShowMandatory = true;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                    ToolTip = 'Name of the patient customer';
                }

                field("Search Name"; Rec."Search Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Search name for quick lookup';
                }
            }

            group(ContactInformation)
            {
                Caption = 'Contact Information';

                field(Address; Rec.Address)
                {
                    ApplicationArea = All;
                }

                field(City; Rec.City)
                {
                    ApplicationArea = All;
                }
                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = All;
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = All;
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ApplicationArea = All;
                }

            }

            group(PatientDetails)
            {
                Caption = 'Patient Details';

                field("National ID No."; Rec."National ID No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'National Identification Number';
                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    ApplicationArea = All;
                    ToolTip = 'Patient date of birth';
                }
                field(Gender; Rec.Gender)
                {
                    ApplicationArea = All;
                }

            }

            group(Financial)
            {
                Caption = 'Financial Information';

                field("Balance (LCY)"; Rec."Balance (LCY)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Outstanding medical bills amount';
                    Editable = false;
                }
                field("Credit Limit (LCY)"; Rec."Credit Limit (LCY)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Maximum credit limit for medical services';
                }
                field("Payment Terms Code"; Rec."Payment Terms Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Payment terms for medical bills';
                }
                field("Fin. Charge Terms Code"; Rec."Fin. Charge Terms Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Finance charge terms for overdue payments';
                }
                field("Blocked"; Rec."Blocked")
                {
                    ApplicationArea = All;
                    ToolTip = 'Whether the patient customer is blocked from transactions';
                }
            }


        }

        area(FactBoxes)
        {
        }
    }

    var


    trigger OnAfterGetRecord()
    begin

    end;




}