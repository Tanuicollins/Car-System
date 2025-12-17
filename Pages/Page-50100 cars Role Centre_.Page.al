page 50100 "cars Role Centre"
{
    PageType = RoleCenter;
    layout
    {
        area(RoleCenter)
        {
            part(Headline; "Headline RC Administrator")
            {
                ApplicationArea = All;
            }
            part(EmployeeStatistic; "Loyal customers")
            {
                ApplicationArea = All;
                Caption = 'Employee List';
            }
            part(PowerBIEmbeddedReportPart; "Power BI Embedded Report Part")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
    actions
    {
        area(Creation)
        {
            action("Car new")
            {
                ApplicationArea = All;
                Caption = 'New Car';
                Image = Report;
                RunObject = page "Car Order card";
                ToolTip = 'View the custom Area Embedding report.';
            }
        }
        area(Processing)
        {
            action(MyCustomRepor)
            {
                ApplicationArea = All;
                Caption = 'Customer Report';
                Image = Report;
                RunObject = report "Customer  ";
                ToolTip = 'View the custom Area Embedding report.';
            }

        }
        area(Sections)
        {
            group(report)
            {

            }
            group("Vehicle List")
            {
                action("Car")
                {
                    ApplicationArea = All;
                    Caption = 'Car List';
                    Image = Report;
                    RunObject = page "Vehicle List";
                    ToolTip = 'View the custom Area Embedding report.';
                }
            }
            group("Customer Registration")
            {

                action("Registration")
                {
                    ApplicationArea = All;
                    Caption = 'registration';
                    Image = Report;
                    RunObject = page "Registration  List";
                    ToolTip = 'View the custom Area Embedding report.';
                }
                action("Registered")
                {
                    ApplicationArea = All;
                    Caption = 'registered';
                    RunObject = page "Vehicle Customer List";
                    ToolTip = 'View the custom Area Embedding report.';
                }



            }
            group(Inspections)
            {
                Caption = 'Inspections';


                action(InspectionList)
                {
                    ApplicationArea = All;
                    Caption = 'Inspections';
                    Image = List;
                    RunObject = Page "Inspection List";
                    ToolTip = 'View all vehicle inspection records.';
                }


            }
            group(WorkOrders)
            {
                Caption = 'Work Orders';


                action(WorkOrderList)
                {
                    ApplicationArea = All;
                    Caption = 'Work Orders';
                    Image = List;
                    RunObject = Page "Work Order List";
                    ToolTip = 'View and manage all work orders.';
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
        area(Embedding)
        {
            action(MyCustomRepo)
            {
                ApplicationArea = All;
                Caption = 'Customer Report';
                Image = Report;
                RunObject = report "Customer  ";
                ToolTip = 'View the custom Area Embedding report.';
            }
            action("Car detail")
            {
                ApplicationArea = All;
                Caption = 'Car Order';
                Image = Report;
                RunObject = page "Car Order";
                ToolTip = 'View the custom Area Embedding report.';
            }
            action("Inspection")
            {
                ApplicationArea = All;
                Caption = 'Inspection';
                Image = Report;
                RunObject = page "Inspection Checklist List";
                ToolTip = 'View the custom Area Embedding report.';
            }
            action("Setup")
            {
                ApplicationArea = All;
                Caption = 'Setup';
                Image = Report;
                RunObject = page "Pharmacy Setup";
                ToolTip = 'View the custom Area Embedding ';
            }
        }
    }
}
