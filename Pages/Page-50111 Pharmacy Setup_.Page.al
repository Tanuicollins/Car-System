page 50111 "Pharmacy Setup"
{
    Caption = 'Pharmacy Setup';
    PageType = Card;
    SourceTable = "Pharmacy Setup";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Primary Key"; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the primary key for the pharmacy setup.';
                    Editable = false;
                }
                field("Journal Batch"; Rec."Journal Batch")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series to use for prescription numbers.';
                }
                field("Prescription No"; Rec."Inventory No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series to use for prescription numbers.';
                }
                field("Journal Template"; Rec."Journal Template")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series to use for prescription numbers.';
                }
                field(No; Rec.No)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series to use for prescription numbers.';
                }
                field(Number; Rec.Number)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series to use for prescription numbers.';
                }
                field(Noo; Rec.Noo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series to use for prescription numbers.';
                }
                field(Inspection; Rec.Inspection)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series to use for prescription numbers.';
                }
                field(NoS; Rec.NoS)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series to use for prescription numbers.';
                }
            }
            group(Tax)
            {
                Caption = 'Tax Settings';

                field("Default Tax %"; Rec."Default Tax %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default tax percentage to apply to prescription charges.';
                }
            }
            group(Accounts)
            {
                Caption = 'G/L Accounts';

                field("Revenue G/L Account"; Rec."Revenue G/L Account")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default revenue G/L account for prescription charges.';
                }
                field("Service G/L Account"; Rec."Service G/L Account")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the G/L account for service charges. If blank, the Revenue G/L Account will be used.';
                }
            }
            group(Banking)
            {
                Caption = 'Banking';

                field("Default Bank Account"; Rec."Default Bank Account")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default bank account for receipt postings.';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
        }
    }
    trigger OnOpenPage()
    var
    begin
    end;
}
