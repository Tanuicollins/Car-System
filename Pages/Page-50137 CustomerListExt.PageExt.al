pageextension 50137 CustomerListE extends "Customer List"
{
    // trigger OnOpenPage();
    // begin
    //     Message('App published: Hello world');
    // end;
    procedure ShowTotalCustomerBalanc()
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
