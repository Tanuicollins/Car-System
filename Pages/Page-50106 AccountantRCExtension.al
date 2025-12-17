pageextension 50106 AccountantRCExtension extends "Accountant Role Center"
{
    actions
    {

        addlast(embedding)
        {

            action(MyCustomReport)
            {
                ApplicationArea = All;
                Caption = 'Report';
                Image = Report;
                RunObject = report "Customer  ";
                ToolTip = 'View the custom Area Embedding report.';
            }
            action("Car Order")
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
