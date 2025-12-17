pageextension 50112 SalesReceivable extends "Sales & Receivables Setup"
{
    layout
    {
        addlast("Number Series")
        {

            field(No; Rec.No)
            {

                ApplicationArea = Basic, Suite;

            }
        }
    }

    actions
    {

    }

    var
        myInt: Integer;
}
