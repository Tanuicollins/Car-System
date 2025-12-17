page 50104 "Procedure returnlist"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "procedure Return";
    SourceTable = "procedure ReturnType";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field(TotalVendor; Rec.TotalVendor)
                {

                }
                field(No; Rec.No)
                {

                }

                field(vendorNo; Rec.vendorNo)
                {

                }
            }
        }
        area(Factboxes)
        {

        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {

                trigger OnAction()
                begin

                end;
            }
        }
    }
    trigger OnOpenPage()
    var
        vendorAmount: Record "procedure ReturnType";
    begin
        vendorAmount.CalcFields(TotalVendor)

    end;

    local procedure FindCustomers()
    var
        cust: Record Customer;
        customercount: Integer;
    begin
        customercount := 0;
        if cust.FindSet() then begin
            repeat
                cust.CalcFields("Balance (LCY)");
                if cust."Balance (LCY)" > 10000 then begin
                    Message('Customer %1:%2 has balance %3', cust."No.", cust.Name, cust."Balance (LCY)");
                    customercount += 1;
                end;
            until cust.Next() = 0
        end;

    end;

    procedure FindFirstCustomer()
    var
        customer: Record Customer;
    begin
        if customer.FindFirst() then
            repeat
                customer.CalcFields("Balance (LCY)");
                if customer."Balance (LCY)" > 10000 then begin
                    Message('Found First Customer %1 -%2 (Balance:%3)', customer."No.", customer.Name, customer."Balance (LCY)");
                    exit;
                end;
            until customer.Next() = 0;

    end;

    procedure BalanceSorting()
    var
        customer: Record Customer;
    begin
        customer.SetCurrentKey("No.");
        customer.SetAscending("No.", false);
        if customer.FindSet() then begin
            repeat
                customer.CalcFields("Balance (LCY)");
                if customer."Balance (LCY)" > 10000 then begin
                    Message('sorted by No descending %1 Balance % 2', customer."No.", customer."Balance (LCY)");
                    exit;
                end;
            until customer.Next() = 0;
        end;

    end;

    procedure FastCountUsingBalance(): Integer
    var
        customer: Record Customer;
        count: Integer;
    begin
        customer.SetRange("Balance (LCY)", 1001, 9999999);
        count := customer.Count;
        if count > 0 then
            Message('Found %1 customers using Balance', count);
        exit(count)
    end;

    procedure EvaluateDemonstration()
    var
        Text: Text;
        NumberValue: Decimal;
        ConvertOk: Boolean;



    begin
        Text := '12345.67';
        ConvertOK := EVALUATE(NumberValue, Text);
        if ConvertOk then
            Message('converted %1 to number', Text, NumberValue);
        // chartofAccount     

    end;

    procedure Format1()
    var
        SalesAmount: Decimal;
    begin
        SalesAmount := 1234567.89;
        Message('Sales %1', FormatSeparators(SalesAmount))

    end;

    procedure FormatSeparators(Value: Decimal) FormatText: Text
    begin
        FormatText := Format(Value, 0, '<Precision,2:2><Standard Format,0>');
        cust.Get('45678');
    end;

    var
        cust: Record "Sales Line";

    procedure Test1(): Date

    begin

        exit(today)

    end;

    local procedure MyProcedure(): Integer
    var
        myInt: Integer;
    begin

        exit(Random(1000))

    end;

    local procedure varprocedure(number: Integer; var total: Integer)
    var
        myInt: Integer;
    begin
        number := 4

    end;


}