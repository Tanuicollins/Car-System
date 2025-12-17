// Welcome to your new AL extension.
// Remember that object names and IDs should be unique across all extensions.
// AL snippets start with t*, like tpageext - give them a try and happy coding!

namespace DefaultPublisher.ALProject1;

using Microsoft.Sales.Customer;
using Microsoft.Sales.Receivables;
using Microsoft.Finance.Currency;

pageextension 50100 CustomerListExt extends "Customer List"
{
    // trigger OnOpenPage();
    // begin
    //     Message('App published: Hello world');
    // end;

    procedure ShowTotalCustomerBalance()
    var
        Customer: Record Customer;
        TotalBalance: Decimal;
    begin
        // Calculate total of Balance field for all customers
        Customer.CalcSums(Amount);

        // Show the result in a message
        Message('Total balance of all customers is: %1', TotalBalance);
    end;

}
