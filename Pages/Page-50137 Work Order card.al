page 50137 "Work Order Card"
{
    PageType = Document;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "Work Order Header";
    Caption = 'Work Order';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."Noo")
                {
                    ApplicationArea = All;
                    Editable = false;

                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ShowMandatory = true;

                }
                field("Vehicle No."; Rec."Vehicle No.")
                {
                    ApplicationArea = All;
                    Importance = Promoted;

                    trigger OnValidate()
                    var
                        Vehicle: Record Vehicle;
                    begin
                        if Vehicle.Get(Rec."Vehicle No.") then begin

                        end;
                    end;
                }
                field("Work Order Type"; Rec."Work Order Type")
                {
                    ApplicationArea = All;
                    Importance = Promoted;


                }
                field(Priority; Rec.Priority)
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }


                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Requested Start Date"; Rec."Requested Start Date")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }





                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Promoted;
                }



                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                    Editable = false;
                }


                field("Inspection No."; Rec."Inspection No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }

            }
            part(WorkOrderLines; "Work Order Lines Subform")
            {
                ApplicationArea = All;
                Caption = 'Work Order Lines';
                SubPageLink = "Work Order No." = field("Noo");
                UpdatePropagation = Both;
            }


        }

    }

    actions
    {
        area(Processing)
        {
            group(WorkOrder)
            {
                Caption = 'Work Order';

                action(StartWorkOrder)
                {
                    ApplicationArea = All;
                    Caption = 'Start Work Order';
                    Image = Start;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Start the work order and update status to In Progress.';


                }

                action(CompleteWorkOrder)
                {
                    ApplicationArea = All;
                    Caption = 'Complete Work Order';
                    Image = Complete;
                    // Enabled = Rec.Status = Rec.Status::"In Progress";
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Mark the work order as completed.';

                }

                action(CloseWorkOrder)
                {
                    ApplicationArea = All;
                    Caption = 'Close Work Order';
                    Image = Close;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Close the completed work order.';

                    trigger OnAction()
                    begin
                    end;

                }

                action(ReopenWorkOrder)
                {
                    ApplicationArea = All;
                    Caption = 'Re-open Work Order';
                    Image = ReOpen;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Re-open a completed or closed work order.';


                }

            }

            group(Lines)
            {
                Caption = 'Lines';

                action(AddLaborLine)
                {
                    ApplicationArea = All;
                    Caption = 'Add Labor Line';
                    Image = Resource;
                    Promoted = true;
                    PromotedCategory = New;
                    ToolTip = 'Add a new labor line to the work order.';


                }

                action(AddPartLine)
                {
                    ApplicationArea = All;
                    Caption = 'Add Part Line';
                    Image = Item;
                    Promoted = true;
                    PromotedCategory = New;
                    ToolTip = 'Add a new part line to the work order.';


                }

                action(CopyLinesFromService)
                {
                    ApplicationArea = All;
                    Caption = 'Copy from Service History';
                    Image = Copy;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Copy service history items to work order lines.';



                }
            }

            group(Print)
            {
                Caption = 'Print';

                action(PrintWorkOrder)
                {
                    ApplicationArea = All;
                    Caption = 'Print Work Order';
                    Image = PrintReport;
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedIsBig = true;
                    ToolTip = 'Print the work order document.';


                }

                action(PrintEstimate)
                {
                    ApplicationArea = All;
                    Caption = 'Print Estimate';
                    Image = PrintCostOverview;
                    Promoted = true;
                    PromotedCategory = Report;
                    ToolTip = 'Print work order estimate for customer.';

                }
            }



        }
    }

    trigger OnAfterGetRecord()
    begin


    end;






    var
        HighCompletion: Boolean;
        OverBudget: Boolean;
        ApprovalStatusStyle: Boolean;
}