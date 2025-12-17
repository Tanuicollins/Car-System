table 50101 FlowFilter
{
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1;"No"; Code[20])
        {
        
        
            
        }
        field(2;"Currency Filter"; Code[20])
        {
           TableRelation=Currency;
            
            
        }
      field(6; "Total Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = Sum("Detailed Cust. Ledg. Entry"."Amount (LCY)"
            where (
                "Customer No." = Field("No"),
                "Currency Code" = Field("Currency Filter") 
                ));
        }
    }
    
    keys
    {
        key(Key1;"No")
        {
            
        }
    }
    
    fieldgroups
    {
        // Add changes to field groups here
    }
    
    var
        myInt: Integer;
    
    trigger OnInsert()
    begin
        
    end;
    
    trigger OnModify()
    begin
        
    end;
    
    trigger OnDelete()
    begin
        
    end;
    
    trigger OnRename()
    begin
        
    end;
    
}
