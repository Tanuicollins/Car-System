page 50140 "Service History List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Service History";
    CardPageId = "Service History Card"; // You'll create this card next.
    Caption = 'Service History';
    Editable = false; // Typically, you edit via the card page.

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Visible = false; // Often hidden as it's a system number.
                }
                field("Vehicle No."; Rec."Vehicle No.")
                {
                    ApplicationArea = All;
                }
                field("Service Date"; Rec."Service Date")
                {
                    ApplicationArea = All;
                }
                field("Odometer Reading"; Rec."Odometer Reading")
                {
                    ApplicationArea = All;
                }
                field("Service Type Code"; Rec."Service Type Code")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(Cost; Rec.Cost)
                {
                    ApplicationArea = All;
                }
                field("Next Service Due Date"; Rec."Next Service Due Date")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = IsOverdue;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CreateNewService)
            {
                ApplicationArea = All;
                Caption = 'New Service Entry';
                Image = NewDocument;
                Promoted = true;
                PromotedCategory = New;
                RunObject = page "Service History Card";
                RunPageMode = Create;
            }
        }
    }

    // Trigger to change the style of overdue services
    trigger OnAfterGetRecord()
    begin
        IsOverdue := (Rec."Next Service Due Date" <> 0D) and (Rec."Next Service Due Date" < WorkDate());
    end;

    var
        IsOverdue: Boolean;
}