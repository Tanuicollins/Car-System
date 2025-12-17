page 50134 "Vehicle List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = vehicle;
    CardPageId = "Vehicle Card";
    

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No"; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the vehicle';
                }
                field("License Plate"; Rec."License Plate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the license plate';
                }
                field(Make; Rec.Make)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the vehicle make.';
                }
                field(Model; Rec.Cost)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the vehicle model.';
                }

                field("Battery Voltage"; Rec."Battery Voltage")
                {
                    ApplicationArea = All;
                }
                field("Brake System"; Rec."Brake System")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the vehicle status.';
                    Style = Strong;

                }
                field(CreatedBy; Rec.CreatedBy)
                {
                    ApplicationArea = All;
                }
                field("Engine Oil"; Rec."Engine Oil")
                {
                    ApplicationArea = All;
                }
                field("Lincense Plate"; Rec."License Plate")
                {
                    ApplicationArea = All;
                }
                field("Linked Equipment"; Rec."Linked Equipment")
                {
                    ApplicationArea = All;
                }
                field("Max Payload"; Rec."Max Payload")
                {
                    ApplicationArea = All;
                }

            }
        }
        area(Factboxes)
        {
        }
    }

}
