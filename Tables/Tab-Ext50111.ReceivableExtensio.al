namespace ALProject.ALProject;

using Microsoft.Sales.Setup;
using Microsoft.Foundation.NoSeries;

tableextension 50111 "Receivable Extension" extends "Sales & Receivables Setup"
{
    fields
    {
        field(50100; No; Code[50])
        {
            Caption = 'No';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }

        field(50101; "Code"; Code[50])
        {
            Caption = 'No';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }

    }
}
