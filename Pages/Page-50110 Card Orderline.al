page 50110 "Car Order Line"
{
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = Lists;
    AutoSplitKey = true;
    Caption = 'Lines';
    SourceTable = "Car Order Line";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field(Type; Rec.Type)
                {

                }
                field(No; Rec.No)
                {

                }
                field(Description; Rec.Description)
                {

                }
                field("Location Code"; Rec."Location Code")
                {

                }
                field(Quantity; Rec.Quantity)
                {

                }
                field("Unit Price"; Rec."Unit Price")
                {

                }
            }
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