report 50105 "Customer  "
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    RDLCLayout = 'myreport.rdlc';
    DefaultLayout = RDLC;

    dataset
    {
        dataitem(Customer; Customer)
        {


            column(Customer_No; "No.")
            {
                Caption = 'Customer No.';
            }

            column(Name; Name)
            {

            }
            column(city; City)
            {

            }
            column(Customer_Balance_LCY; "Balance (LCY)")
            {

            }
            column(Contact; Contact)
            {

            }
            column(Partner_Type; "Partner Type")
            {

            }

            dataitem("Cust. Ledg. Entry"; "Cust. Ledger Entry")
            {
                DataItemLink = "Customer No." = field("No.");
                // DataItemTableView = sorting("Customer No.", "Posting Date");

                column(Detailed_Entry_No; "Entry No.")
                {
                    Caption = 'Detailed Entry No.';
                }
                column(Detailed_Posting_Date; "Posting Date")
                {
                    Caption = 'Posting Date';
                }

                column(Detailed_Amount; Amount)
                {
                    Caption = 'Detailed Amount';
                }
                column(Companypic; companyinfo.picture)
                {
                    Caption = 'Detailed Amount';
                }

            }

            trigger OnAfterGetRecord()
            var

                CustomerBalanceLCY: Decimal;
            begin

                CalcFields("Balance (LCY)");
                CustomerBalanceLCY := "Balance (LCY)";
                if CustomerBalanceLCY <= 10000 then
                    CurrReport.Skip();
            end;

        }
    }

    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                group(GroupName)
                {

                }
            }
        }




    }

    trigger onpreReport()
    begin
        companyinfo.get;
        companyinfo.CalcFields(Picture);

    end;



    var
        myInt: Integer;
        companyinfo: Record "Company Information";
}
