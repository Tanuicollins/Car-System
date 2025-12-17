page 50113 "Service History Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Service History";
    Caption = 'Service History Card';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Editable = false; // Auto-incremented, so not editable.
                }
                field("Vehicle No."; Rec."Vehicle No.")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                    Importance = Promoted;

                    trigger OnValidate()
                    var
                        Vehicle: Record Vehicle;
                    begin
                        // Optional: When vehicle changes, you could look up and populate its current odometer.
                        if Vehicle.Get(Rec."Vehicle No.") then;
                    end;
                }
                field("Service Date"; Rec."Service Date")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("Odometer Reading"; Rec."Odometer Reading")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
            }
            group(Details)
            {
                Caption = 'Service Details';
                field("Service Type Code"; Rec."Service Type Code")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    var
                        ServiceType: Record "Service Type";
                    begin
                        // Optional: Auto-fill description from Service Type
                        if ServiceType.Get(Rec."Service Type Code") then
                            Rec.Description := ServiceType.Description;
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Technician Notes"; Rec."Technician Notes")
                {
                    ApplicationArea = All;
                    MultiLine = true; // Allows for longer text entry.
                }
            }
            group(Financial)
            {
                Caption = 'Financial';
                field(Cost; Rec.Cost)
                {
                    ApplicationArea = All;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                }
                field("Invoice No."; Rec."Invoice No.")
                {
                    ApplicationArea = All;
                }
            }
            group(Planning)
            {
                Caption = 'Next Service Planning';
                field("Next Service Due Date"; Rec."Next Service Due Date")
                {
                    ApplicationArea = All;
                }
                field("Next Service Odometer"; Rec."Next Service Odometer")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}