page 50151 "Inspection Checklist Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Inspection Checklist";
    Caption = 'Inspection Checklist';
    DeleteAllowed = true;
    InsertAllowed = true;
    ModifyAllowed = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                
                field("Inspection Type Code"; Rec."Inspection Type Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the inspection type code';
                    ShowMandatory = true;
                    
                    trigger OnValidate()
                    begin
                        CurrPage.Update(true);
                    end;
                }
                field("Line No."; Rec.InspectNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the line number';
                    ShowMandatory = true;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the checklist item description';
                    MultiLine = true;
                    ShowMandatory = true;
                }
            }
            
            group(Details)
            {
                Caption = 'Details';
                
                field(Category; Rec.Category)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the category of the checklist item';
                }
                field("Critical Item"; Rec."Critical Item")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if this is a critical item. If this item fails, the whole inspection fails';
                }
                field("Pass Criteria"; Rec."Pass Criteria")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the pass criteria for this checklist item';
                    MultiLine = true;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(GoBackToList)
            {
                ApplicationArea = All;
                Caption = 'Back to List';
                ToolTip = 'Go back to the checklist list';
                Image = List;
                
                
                trigger OnAction()
                begin
                    CurrPage.Close();
                end;
            }
        }
        area(Promoted)
        {
            actionref(GoBackToListRef; GoBackToList)
            {
            }
        }
    }

   
}