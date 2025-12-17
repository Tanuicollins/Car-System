page 50108 "Car Order card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Car Order";

    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                field(NO; Rec.NO)
                {

                }

                field("Customer No"; Rec."Customer No")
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
                field(Posted; Rec.Posted)
                {

                }

            }
            part("Car order"; "Car Order Line")
            {
                SubPageLink = "Document No." = field(NO);

            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(PostInvoice)
            {
                ApplicationArea = All;
                Caption = 'Post Invoice';
                ToolTip = 'Post the car order invoice';
                Image = Post;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    PaymentManagement: Codeunit "Payment Management";
                begin

                end;
            }



            action(Release)
            {
                ApplicationArea = All;
                Caption = 'Release';
                ToolTip = 'Release the car order';
                Image = ReleaseDoc;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    if Confirm('Are you sure you want to release this order?') then begin
                        Rec."Status" := Rec.Status::Release;
                        Rec.Modify(true);
                        Message('Order %1 has been released.', Rec.NO);
                    end;
                end;
            }

            action(Reopen)
            {
                ApplicationArea = All;
                Caption = 'Reopen';
                ToolTip = 'Reopen the car order';
                Image = ReOpen;
                Promoted = true;
                PromotedCategory = New;

                trigger OnAction()
                begin
                    if Confirm('Are you sure you want to reopen this order?') then begin
                        Rec.Status := Rec.Status::Open;
                        Rec.Posted := false;
                        Rec.Modify(true);
                        Message('Order %1 has been reopened.', Rec.NO);
                    end;
                end;
            }

        }
    }

    var
        myInt: Integer;
}