page 50129 "Inspection Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Inspection Header";
    Caption = 'Inspection Card';


    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General Information';

                field("Inspection No."; Rec."Inspection No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique inspection number.';
                    ShowMandatory = true;

                    Editable = false;
                }
                field("Vehicle No."; Rec."Vehicle No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the vehicle being inspected.';
                    ShowMandatory = true;
                }

                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of the inspection.';
                    Style = Strong;
                    StyleExpr = StatusStyleExpr;
                }



                field("Inspection Date"; Rec."Inspection Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the inspection was performed.';
                }
                field("Inspection Time"; Rec."Inspection Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time when the inspection was performed.';
                }



                field("Inspector Name"; Rec."Inspector Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the inspector.';
                }
                field("Odometer Reading"; Rec."Odometer Reading")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the odometer reading at the time of inspection.';

                }



            }


            part(InspectionLines; "Inspection Lines Subform")
            {
                ApplicationArea = All;
                Caption = 'Checklist Items';
                SubPageLink = "Inspection No." = field("Inspection No.");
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
                Image = WorkOrder;

                action(CreateWorkOrder)
                {
                    ApplicationArea = All;
                    Caption = 'Create Work Order';
                    Image = NewWorkOrder;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Create a work order from failed inspection items.';
                    trigger OnAction()
                    var
                        WorkOrderCreated: Boolean;
                    begin
                        if Confirm('Create work order ?', true) then begin
                            WorkOrderCreated := CreateWorkOrderFromFailedItems();
                            if WorkOrderCreated then
                                Message('Work order created successfully.');
                        end;
                    end;
                }



                action(SendToWorkList)
                {
                    ApplicationArea = All;
                    Caption = 'Send to Work List';
                    Image = SendTo;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Send failed inspection items to work order list.';

                }
            }


        }




    }
    trigger OnOpenPage()

    begin
        Rec.status := Rec.status::Open;

    end;

    trigger OnAfterGetRecord()
    begin


    end;

    trigger OnModifyRecord(): Boolean
    begin

    end;

    var
        StatusStyleExpr: Boolean;
        ItemsPassedStyle: Boolean;
        ItemsFailedStyle: Boolean;
        CriticalFailuresStyle: Boolean;
        IsExpired: Boolean;

    local procedure CreateWorkOrderFromFailedItems(): Boolean
    var
        WorkOrderHeader: Record "Work Order Header";
        WorkOrderLine: Record "Work Order Line";
        InspectionLine: Record "Inspection Line";
        Vehicle: Record Vehicle;
        LineNo: Integer;
    begin

        InspectionLine.SetRange("Inspection No.", Rec."Inspection No.");
        InspectionLine.SetRange(Result, InspectionLine.Result::Fail);
        if InspectionLine.IsEmpty() then begin
            Message('No failed items found in inspection.');
            exit(false);
        end;
        if not Vehicle.Get(Rec."Vehicle No.") then begin
            Message('Vehicle %1 not found.', Rec."Vehicle No.");
            exit(false);
        end;
        WorkOrderHeader.Init();
        WorkOrderHeader."Noo" := GetNextWorkOrderNo();
        WorkOrderHeader.Description := 'Repairs from Inspection ' + Rec."Inspection No.";
        WorkOrderHeader."Vehicle No." := Rec."Vehicle No.";
        WorkOrderHeader."Creation Date" := Today();
        WorkOrderHeader."Creation Time" := Time();
        WorkOrderHeader."Created By" := UserId();
        WorkOrderHeader."Requested Start Date" := Today();
        WorkOrderHeader."Inspection No." := Rec."Inspection No.";
        WorkOrderHeader.Insert();
        LineNo := 10000;
        InspectionLine.FindSet();
        repeat
            WorkOrderLine.Init();
            WorkOrderLine."Work Order No." := WorkOrderHeader."Noo";
            WorkOrderLine."Line No." := LineNo;
            WorkOrderLine.Type := WorkOrderLine.Type::Labor;
            WorkOrderLine.Description := 'Repair: ' + InspectionLine."Checklist Item";
            WorkOrderLine."Detailed Description" := InspectionLine.Notes;
            WorkOrderLine.Insert();
            LineNo += 10000;
        until InspectionLine.Next() = 0;
        Rec.Modify();
        exit(true);
    end;

    local procedure GetNextWorkOrderNo(): Code[20]
    var
        WorkOrderHeader: Record "Work Order Header";
        Pharmacy: Record "Pharmacy Setup";
        NoSeriesMgt: Codeunit "No. Series";
    begin



        if WorkOrderHeader.Noo = '' then
            Pharmacy.Get();
        Pharmacy.TestField(Noo);

        WorkOrderHeader.Noo := NoSeriesMgt.GetNextNo(Pharmacy."Noo", 0D, true);
        exit(WorkOrderHeader.Noo)
    end;

}