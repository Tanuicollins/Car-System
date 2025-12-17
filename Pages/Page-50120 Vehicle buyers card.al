page 50120 "Vehicle buyers Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = CarCustomers;
    Caption = 'Vehicle buyers card';

    layout
    {
        area(Content)
        {
            group("Personal Details")
            {
                Caption = ' Details';
                Editable = IsEditable;

                field("No."; Rec."No")
                {
                    ApplicationArea = All;

                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ShowMandatory = true;

                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;

                }

                field(Gender; Rec.Gender)
                {
                    ApplicationArea = All;
                    ShowMandatory = true;

                }

            }



            // Contact Information
            group(ContactInformation)
            {
                Caption = 'Contact Information';
                Editable = IsEditable;

                field(Address1; Rec.Address)
                {
                    ApplicationArea = All;

                }


                field("National ID"; Rec."National ID")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;

                }

            }


            // Emergency Contact
            group(ALternative)
            {
                Caption = 'Alternative Contact';
                Editable = IsEditable;


                field("Emergency Contact Address"; Rec."Emergency Contact Address")
                {
                    ApplicationArea = All;
                    Caption = 'Alternative Address';

                }

                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = All;

                    Importance = Promoted;
                }
            }


            group(RegistrationDetails)
            {
                Caption = 'Registration Details';
                Editable = IsEditable;

                field("Registration Date"; Rec."Registration Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Creation DateTime"; Rec."Creation DateTime")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(status; Rec.status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }

            }



        }


    }

    actions
    {
        area(Processing)
        {
            action("Register as Customer")
            {
                ApplicationArea = All;
                Caption = 'Register ';
                Image = Customer;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Create a customer record for this for billing purposes';


                trigger OnAction()
                var
                    RegistrationMngt: Codeunit "Registration Mngt";
                begin
                    if Confirm('Register  %1 ? This will create a  record in the system.', true, Rec.Name) then
                        if RegistrationMngt.Register(Rec) then begin
                            Rec.status := Rec.status::Active;
                            Message('%1 successfully registered as customer. Customer No.: %2', Rec.Name, Rec."No");
                            ;
                        end

                        else
                            Error('registration failed. Please check the patient details.');
                end;
            }

            action("Open Customer Card")
            {
                ApplicationArea = All;
                Caption = 'Open Customer Card';
                Image = Customer;
                Promoted = true;
                PromotedCategory = Process;

            }


        }
    }
    var
        // IsEditable: Boolean;
        StatusStyleExpr: Text;


        IsEditable: Boolean;


    trigger OnOpenPage()
    begin
        IsEditable := (Rec.Status = Rec.Status::Draft);

    end;

    trigger OnAfterGetCurrRecord()
    begin
        IsEditable := (Rec.Status = Rec.Status::Draft);

    end;



}