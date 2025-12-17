page 50138 "Work Order Lines Subform"
{
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Work Order Line";
    Caption = 'Work Order Lines';
    AutoSplitKey = true;
    MultipleNewLines = true;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of work order line.';


                }

                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of the work order line.';
                }
                field("Detailed Description"; Rec."Detailed Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies detailed information about the work to be performed.';
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity of the resource, item, or service.';
                    DecimalPlaces = 0 : 5;
                    MinValue = 0;


                }



                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unit price of the resource, item, or service.';
                    AutoFormatType = 2;
                    MinValue = 0;

                }


                field(Completed; Rec.Completed)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this line item has been completed.';


                }
                // Labor-specific fields


                // Visible = Rec.Type = Rec.Type::Labor;

                field("Resource No."; Rec."Resource No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the resource assigned to this labor line.';
                    Visible = Rec.Type = Rec.Type::Labor;
                }
                field("Expected Hours"; Rec."Expected Hours")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expected hours for this labor task.';
                    DecimalPlaces = 0 : 2;
                    MinValue = 0;
                    Visible = Rec.Type = Rec.Type::Labor;
                }
                field("Actual Hours"; Rec."Actual Hours")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the actual hours spent on this labor task.';
                    DecimalPlaces = 0 : 2;
                    MinValue = 0;
                    Visible = Rec.Type = Rec.Type::Labor;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start date for this labor task.';
                    Visible = Rec.Type = Rec.Type::Labor;
                }
                field("Start Time"; Rec."Start Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start time for this labor task.';
                    Visible = Rec.Type = Rec.Type::Labor;
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the end date for this labor task.';
                    Visible = Rec.Type = Rec.Type::Labor;
                }
                field("End Time"; Rec."End Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the end time for this labor task.';
                    Visible = Rec.Type = Rec.Type::Labor;
                }
            }
        }

    }



    actions
    {
        area(Processing)
        {

        }
    }










}