page 50126 "Inspection Lines Subform"
{
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Inspection Line";
    AutoSplitKey = true;
    Caption = 'Checklist Items';


    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Checklist Item"; Rec."Checklist Item")
                {
                    ApplicationArea = All;
                    
                }
                field(Category; Rec.Category)
                {
                    ApplicationArea = All;
                
                }
                field("Critical Item"; Rec."Critical Item")
                {
                    ApplicationArea = All;
            
                }
                field(Result; Rec.Result)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specify Pass, Fail, or N/A for this item.';

                    trigger OnValidate()
                    begin


                    end;
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = All;
                    ToolTip = 'Add notes or comments about this item.';
                }

                field("Requires Follow-up"; Rec."Requires Follow-up")
                {
                    ApplicationArea = All;
                    ToolTip = 'Mark if this item requires follow-up action.';
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        // Update line-specific logic
    end;




}