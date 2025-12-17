page 50105 "Loyal customers"
{
    PageType = CardPart;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Customer;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {

                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the number of the customer. The field is either filled automatically from a defined number series, or you enter the number manually because you have enabled manual number entry in the number-series setup.';
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the name of the customer.';
                }
                field("Balance (LCY)"; Rec."Balance (LCY)")
                {
                    ToolTip = 'Specifies the payment amount that the customer owes for completed sales. This value is also known as the customer''s balance.';
                }
                field(Address; Rec.Address)
                {
                    ToolTip = 'Specifies the value of the Address field.';
                }
                field(City; Rec.City)
                {
                    ToolTip = 'Specifies the value of the City field.';
                }
                field(Contact; Rec.Contact)
                {
                    ToolTip = 'Specifies the contact person at the customer''s company.';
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
                begin

                end;
            }
        }
    }
    trigger OnOpenPage()
    var
        customer: Record Customer;

        count: Integer;


    begin

        count := 0;
        if customer.FindSet() then
            repeat
                customer.CalcFields("Balance (LCY)");
                rec.SetFilter("Balance (LCY)", '>%1', 0);
                if customer."Balance (LCY)" > 0 then
                    count += 1;

            until customer.Next() = 0;
       
    end;
       

       local procedure MyProcedure():Boolean
       var
        workOrderheader:Record "Work Order Header";
        Workorderline:Record "Work Order Line";
        inspectionline:Record "Inspection Line";
        Vehicle:Record vehicle;
        Inspection:Record "Inspection Header";
        LineNo:Integer;
       begin
        inspectionline.SetRange("Inspection No.",Inspection."Inspection No.");
        inspectionline.SetRange(Result,inspectionline.Result::Fail);
        if inspectionline.IsEmpty then
         begin
            Message('No failed Item found in the inspection');
            exit(false)

        end;
        if not Vehicle.Get(Inspection."Vehicle No.") then 
        begin
            Message('message no vehicle found %1',Inspection."Vehicle No.");
            exit(false)
        end;
        workOrderheader.Init();
        workOrderheader.Description:='Repairs from inspection' +Inspection."Vehicle No.";
        workOrderheader."Vehicle No.":=Inspection."Vehicle No.";
        workOrderheader."Creation Time":= Time();
        workOrderheader."Creation Date":=Today();
        workOrderheader.Insert();
        LineNo:=10000;
        if Inspection.FindSet() then
        repeat
        Workorderline."Work Order No." :=workOrderheader.Noo;
        Workorderline."Line No." := LineNo;
        Workorderline.Type :=Workorderline.Type::Labor;
        Workorderline.Insert()
        until Inspection.Next()=0;
        Inspection.Modify();
        exit(true);




        
       end;
}