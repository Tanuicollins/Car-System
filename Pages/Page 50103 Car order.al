page 50103 "Car Order"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "Car Order card";
    SourceTable = "Car Order";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field(No; Rec.NO)
                {

                }
                field("Customer Name"; Rec."Customer Name")
                {

                }
                field("contact"; Rec.Contact)
                {

                }
                field("Document Date"; Rec."Document Date")
                {

                }
                field(" Posting Date"; Rec."Posting Date")
                {

                }
                field("Order Date"; Rec."Order date")
                {

                }
                field("Status"; Rec.status)
                {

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