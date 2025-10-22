page 50228 "EcoParticipation Rates Card"
{
    Caption = 'Eco-participation scales', comment = 'FRA="Barèmes éco-participation"';
    PageType = Card;
    SourceTable = "EcoParticipation Rates";
    ApplicationArea = All;
    UsageCategory = Tasks;
    Editable = true;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General', Comment = 'FRA="Général"';

                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                }
                field("EcoParticipation Code"; Rec."EcoParticipation Code")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
                field("Unit Price Excl. VAT"; Rec."Unit Price Excl. VAT")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Processing)
            {
                Caption = 'Actions', Comment = 'FRA="Actions"';

                action(OpenList)
                {
                    Caption = 'View All', Comment = 'FRA="Afficher tout"';
                    ApplicationArea = All;
                    Image = List;
                    RunObject = page "EcoParticipation Rates List";
                }
            }
        }
    }
}
