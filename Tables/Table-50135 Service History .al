table 50135 "Service History"
{
    DataClassification = ToBeClassified;
    Caption = 'Service History';
    DrillDownPageId = "Service History List";
    LookupPageId = "Service History List";
    
    fields
    {
        // Primary Key
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = CustomerContent;
            AutoIncrement = true; // System will assign the next number automatically.
        }
        
        // Link to the Vehicle
        field(2; "Vehicle No."; Code[20])
        {
            Caption = 'Vehicle No.';
            DataClassification = CustomerContent;
            TableRelation = Vehicle; // Creates a lookup to your Vehicle table.
            NotBlank = true; // This field must be filled in.
        }
        
        // Core Service Data
        field(3; "Service Date"; Date)
        {
            Caption = 'Service Date';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(4; "Odometer Reading"; Integer)
        {
            Caption = 'Odometer Reading (km)';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(5; "Service Type Code"; Code[10])
        {
            Caption = 'Service Type Code';
            DataClassification = CustomerContent;
            TableRelation = "Service Type"; // Links to the setup table.
        }
        field(6; Description; Text[250])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        
        // Cost and Vendor
        field(7; Cost; Decimal)
        {
            Caption = 'Cost';
            DataClassification = CustomerContent;
            AutoFormatType = 1; // Uses the general amount format from system settings.
            MinValue = 0;
        }
        field(8; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            DataClassification = CustomerContent;
            TableRelation = Vendor; // Standard BC table for suppliers.
        }
        field(9; "Invoice No."; Code[20])
        {
            Caption = 'Invoice No.';
            DataClassification = CustomerContent;
        }
        
        // Planning for next service
        field(10; "Next Service Due Date"; Date)
        {
            Caption = 'Next Service Due Date';
            DataClassification = CustomerContent;
        }
        field(11; "Next Service Odometer"; Integer)
        {
            Caption = 'Next Service Odometer (km)';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(12; "Technician Notes"; Text[2048])
        {
            Caption = 'Technician Notes';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        // Key to quickly find all services for a specific vehicle
        key(ByVehicle; "Vehicle No.", "Service Date")
        {
        }
        // Key to quickly find overdue services
        key(ByDueDate; "Next Service Due Date")
        {
        }
    }
    
    // Field Groups provide quick summaries in lookups
    fieldgroups
    {
        fieldgroup(DropDown; "Service Date", Description, Cost)
        {
        }
    }
}