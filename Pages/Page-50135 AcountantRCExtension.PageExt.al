pageextension 50135 AccountantRCExt extends "Accountant Role Center"
{
    actions
    {
        addlast(embedding)
        {
            action(MyCustomRepor)
            {
                ApplicationArea = All;
                Caption = 'Report';
                Image = Report;
                RunObject = report "Customer  ";
                ToolTip = 'View the custom Area Embedding report.';
            }
            action("Car Orde")
            {
                ApplicationArea = All;
                Caption = 'Car Order';
                Image = Report;
                RunObject = page "Car Order";
                ToolTip = 'View the custom Area Embedding report.';
            }
        }
    }
}
