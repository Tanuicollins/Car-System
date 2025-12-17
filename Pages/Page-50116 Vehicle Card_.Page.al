page 50116 "Vehicle Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = vehicle;
    PromotedActionCategories = 'New,Process,Reports,NewDocument,Payment ';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Editable = IsEditable;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique identification number for the vehicle.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of the vehicle (e.g., "Company Van - Sales Dept").';
                }
                field("License Plate"; Rec."License Plate")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("VIN"; Rec."VIN")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Vehicle Identification Number.';
                    ShowMandatory = true;
                }
                field(Make; Rec.Make)
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field(Model; Rec.Cost)
                {
                    ApplicationArea = All;
                }


            }
            group(Operational)
            {
                Editable = IsEditable;
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the vehicle status.';
                    StyleExpr = StatusStyleExpr;
                }
                field("Battery Voltage"; Rec."Battery Voltage")
                {
                    ApplicationArea = All;
                }
                field(operator; Rec.operator)
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("Current Meter"; Rec."Current Meter")
                {
                    ApplicationArea = All;
                }

                field(CreatedBy; Rec.CreatedBy)
                {
                    ApplicationArea = All;
                }

                field("Rear Left Pressure"; Rec."Rear Left Pressure")
                {
                    ApplicationArea = All;
                }
                field("Meter Entry Date"; Rec."Meter Entry Date")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Engine Oil"; Rec."Engine Oil")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Linked Equipment"; Rec."Linked Equipment")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
            }
            group(Dates)
            {
                Editable = IsEditable;
                field("Registration Date"; Rec."Registration Date")
                {
                    ApplicationArea = All;
                }

                field("Brake System"; Rec."Brake System")
                {
                    ApplicationArea = All;

                }

            }

        }
        area(FactBoxes)
        {
        }
    }
    actions
    {
        area(Processing)
        {
            action(SubmitRegistration)
            {
                Caption = 'Register';
                Image = Item;
                ApplicationArea = All;
                ToolTip = 'Register vehicle';
                Promoted = true;
                PromotedCategory = Process;



                trigger OnAction()
                begin
                    if Confirm('Are you sure you want to submit this  vehicle Registration?') then
                        Rec.Submit();
                    Message('%1 successfully registered . Vehicle No.: %2', Rec.Description, Rec."No.");

                end;
            }

        }
    }


    var
        myInt: Integer;
        StatusStyleExpr: Text;
        IsEditable: Boolean;

    trigger OnAfterGetRecord()
    begin
        SetStatusStyle();
        IsEditable := (Rec.Status = Rec.Status::Draft);
    end;

    trigger OnOpenPage()
    begin
        Rec.status := Rec.status::Draft;
        IsEditable := (Rec.Status = Rec.Status::Draft);

    end;

    local procedure SetStatusStyle()
    begin
        case Rec.Status of
            Rec.Status::Draft:
                StatusStyleExpr := 'Standard';
            Rec.Status::Active:
                StatusStyleExpr := 'Favorable';
            Rec.Status::Inactive:
                StatusStyleExpr := 'Ambiguous';
            Rec.Status::"In Maintenance":
                StatusStyleExpr := 'Strong';
            Rec.Status::"Out of Service":
                StatusStyleExpr := 'Unfavorable';
        end;
    end;


}
