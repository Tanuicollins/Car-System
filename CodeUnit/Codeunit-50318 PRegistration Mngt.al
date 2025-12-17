codeunit 50149 "Registration Mngt"
{
    procedure Register(var carcustomer: Record "CarCustomers"): Boolean
    var
        Customer: Record Customer;
        RegistrationSuccess: Boolean;
    begin

        if not CreateCustomer(carcustomer, Customer) then
            exit(false);
        Update(carcustomer, Customer."No");
        OnAfterRegistered(Customer, carcustomer);
        exit(true);
    end;

    local procedure CreateCustomer(carcustomer: Record "CarCustomers"; var Customer: Record Customer): Boolean
    var
        NoSeriesMgt: Codeunit "No. Series";
        SalesSetup: Record "Sales & Receivables Setup";

    begin

        SalesSetup.Get();
        SalesSetup.TestField("Customer Nos.");
        carcustomer.TestField(Name);
        carcustomer.TestField("National ID");
        Customer.Init();
        Customer."No." := NoSeriesMgt.GetNextNo(SalesSetup."Customer Nos.", Today, true);
        Customer.Name := carcustomer.Name;
        Customer.Address := carcustomer.Address;
        Customer."Post Code" := carcustomer."Post Code";
        Customer."No" := carcustomer."No";
        Customer."Is Carbuyer" := true;
        Customer."National ID No." := carcustomer."National ID";
        Customer."Date of Birth" := carcustomer."Date of Birth";
        Customer.Gender := carcustomer.Gender;
        exit(Customer.Insert(true));

    end;

    local procedure Update(var carcustomer: Record "CarCustomers"; CustomerNo: Code[20])
    begin

        carcustomer."Registration Date" := Today;
        carcustomer."Created By" := UserId;
        carcustomer."Creation DateTime" := CurrentDateTime;
        carcustomer.Modify(true);
    end;







    [IntegrationEvent(false, false)]
    local procedure OnAfterRegistered(var Customer: Record Customer; carcustomer: Record CarCustomers)
    begin
    end;
}