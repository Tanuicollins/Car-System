page 50112 Inventory
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Pharmacy Setup";

    // CardPageId = "Pharmacy Setup";               
    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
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
                field("Default Tax %"; Rec."Default Tax %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default tax percentage to apply to prescription charges.';
                }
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
                field("Default Bank Account"; Rec."Default Bank Account")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default bank account for receipt postings.';
                }
            }
        }
        area(Factboxes)
        {
        }
    }
    actions
    {
        area(Processing)
        {
            action(ActionName)
            {
                trigger OnAction()
                begin
                end;
            }
        }
    }
}
