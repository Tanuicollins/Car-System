page 50136 "Work Order List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Work Order Header";
    CardPageId = "Work Order Card";
    Caption = 'Work Orders';
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."Noo")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Vehicle No."; Rec."Vehicle No.")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Style = Strong;
                    StyleExpr = StatusStyleExpr;
                }
                field(Priority; Rec.Priority)
                {
                    ApplicationArea = All;
                    Style = Attention;
                    StyleExpr = HighPriority;
                }
                
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                }
                field("Requested Start Date"; Rec."Requested Start Date")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = PastDue;
                }
                
              
            
            }
        }




    }



    var
        StatusStyleExpr: Boolean;
        HighPriority: Boolean;
        PastDue: Boolean;
        HighCompletion: Boolean;
        OverBudget: Boolean;
}