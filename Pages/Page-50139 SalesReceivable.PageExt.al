pageextension 50139 SalesReceivabl extends "Sales & Receivables Setup"
{
    layout
    {
        addlast("Number Series")
        {
            field(Noo; Rec.NO)
            {
                ApplicationArea = Basic, Suite;
            }
            field(code; Rec.code)
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
    var
        myInt: Integer;
}
