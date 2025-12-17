page 50146 "Inspection List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Inspection Header";
    CardPageId = "Inspection Card";
    Caption = 'Inspections';
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Inspection No."; Rec."Inspection No.")
                {
                    ApplicationArea = All;
                }
                field("Vehicle No."; Rec."Vehicle No.")
                {
                    ApplicationArea = All;
                }
                field("Inspection Date"; Rec."Inspection Date")
                {
                    ApplicationArea = All;
                }

                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Style = Strong;
                    StyleExpr = StatusStyleExpr;
                }
                field("Inspector Name"; Rec."Inspector Name")
                {
                    ApplicationArea = All;
                }

                field("Valid Until Date"; Rec."Valid Until Date")
                {
                    ApplicationArea = All;
                    Style = Attention;

                }
            }
        }
    }


    trigger OnAfterGetRecord()
    begin

    end;

    var
        StatusStyleExpr: Boolean;
}