page 50122 "Registration  List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = CarCustomers;
    CardPageId = "Vehicle buyers Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {

                field("No."; Rec."No")
                {
                    ApplicationArea = All;

                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;


                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    ApplicationArea = All;

                }
                field("National ID"; Rec."National ID")
                {
                    ApplicationArea = All;

                }
                field(Gender; Rec.Gender)
                {
                    ApplicationArea = All;

                }



                field(Address; Rec.Address)
                {
                    ApplicationArea = All;

                }


                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = All;

                }



                // field(Status; Rec.Status)
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the current status of the application.';
                //     Style = Strong;

                // }
            }
        }
    }






}


