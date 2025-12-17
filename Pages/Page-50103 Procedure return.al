page 50107 "procedure Return"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "procedure ReturnType";

    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                field(Name; Rec.No)
                {

                }
                field(TotalVendor; Rec.TotalVendor)
                {

                }
                field(vendorNo; Rec.vendorNo)
                {

                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {

                trigger OnAction()


                var
                    Ok: Boolean;
                    record: Record "procedure ReturnType";
                begin
                    Ok := record.IsValid(500, 2);

                    if Ok then
                        Message('Amount is valid')
                    else
                        Message('Amount is NOT valid');

                end;

            }
        }
    }

    var
        myInt: Integer;


    procedure FindCustomers()
    begin

    end;

    procedure FindCustomersWithHighBalance()
    var
        Customer: Record Customer;
        CustomerCount: Integer;
    begin
        CustomerCount := 0;

        // Set filter to find all customers first
        if Customer.FindSet() then begin
            repeat
                // Calculate the balance for each customer
                Customer.CalcFields(Balance);

                // Check if balance exceeds 10,000
                if Customer.Balance > 10000 then begin
                    // PROCESSING LOGIC GOES HERE
                    // Example: Display message
                    Message('Customer %1: %2 has balance %3',
                        Customer."No.",
                        Customer.Name,
                        Customer.Balance);

                    CustomerCount += 1;
                end;
            until Customer.Next() = 0;
        end;

        Message('%1 customer(s) found with balance > 10,000', CustomerCount);
    end;

    procedure FindFirstUsingFindFirst()
    var
        Customer: Record Customer;
    begin
        // IMPORTANT: We can't filter directly on Balance (FlowField)
        // So we need to find and check each record

        // This approach still needs a loop but shows the concept
        if Customer.FindFirst() then begin
            repeat
                Customer.CalcFields(Balance);
                if Customer.Balance > 10000 then begin
                    Message('Found first customer: %1 - %2 (Balance: %3)',
                        Customer."No.", Customer.Name, Customer.Balance);
                    exit;
                end;
            until Customer.Next() = 0;
        end;

        Message('No customer found with balance > 10,000');
    end;

    procedure FindHighBalanceCustomerSorted()
    var
        Customer: Record Customer;
    begin
        // Sort customers by Customer No. in descending order (newest first)
        Customer.SetCurrentKey("No.");
        Customer.SetAscending("No.", false); // false = descending

        if Customer.FindSet() then begin
            repeat
                Customer.CalcFields(Balance);
                if Customer.Balance > 10000 then begin
                    Message('Found customer (sorted by No. descending): %1 - Balance: %2',
                        Customer."No.", Customer.Balance);
                    exit;
                end;
            until Customer.Next() = 0;
        end;

        Message('No high balance customers found.');
    end;

    local procedure countUsingcustomers(): Integer
    var
        customers: Record Customer;
        count: Integer;
    begin
        customers.SetRange("Balance (LCY)", 10001, 9999999);
        count := customers.Count;

        if count > 0 then
            Message('the total number of customers %1', count);
        exit(count)

    end;

    local procedure Findcustomerstest()
    var
        customer: Record Customer;
        count: Integer;
    begin
        if customer.FindSet() then begin
            count := 0;
            repeat

                customer.CalcFields("Balance (LCY)");
                if customer."Balance (LCY)" > 0 then
                    Message('custome %1 :%2 has balance %3', customer."No.", customer.Name, customer."Balance (LCY)");
                count += 1;
            until customer.Next() = 0


        end;

    end;

}

