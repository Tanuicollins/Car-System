page 50150 "Inspection Checklist List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Inspection Checklist";
    Caption = 'Inspection Checklists';
    CardPageId = "Inspection Checklist Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Inspection Type Code"; Rec."Inspection Type Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the inspection type code';
                }
                field("Line No."; Rec.InspectNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the line number';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the checklist item description';
                }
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
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(NewChecklist)
            {
                ApplicationArea = All;
                Caption = 'New Checklist';
                ToolTip = 'Create a new inspection checklist';
                Image = New;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;
                
                trigger OnAction()
                var
                    InspectionChecklist: Record "Inspection Checklist";
                    InspectionChecklistCard: Page "Inspection Checklist Card";
                begin
                    InspectionChecklist.Init();
                    InspectionChecklistCard.SetRecord(InspectionChecklist);
                    InspectionChecklistCard.RunModal();
                end;
            }
        }
    }
}