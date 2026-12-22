import type { LegalContent, LegalParams } from "./types";

export const fr = ({ graceDays, backupDays }: LegalParams): LegalContent => ({
  privacy: {
    title: "Politique de confidentialité",
    intro:
      "LifeOS vous aide à gérer votre argent et, bientôt, vos tâches et votre entraînement. Cette page explique ce que nous conservons sur vous, pourquoi, qui nous aide à faire fonctionner le service et comment vous gardez le contrôle.",
    sections: [
      {
        heading: "Qui exploite LifeOS",
        body: [
          "LifeOS est un projet indépendant exploité par un développeur à titre individuel, installé au Maroc. Vous pouvez joindre le responsable à l'adresse de contact indiquée en bas de cette page.",
        ],
      },
      {
        heading: "Ce que nous conservons",
        body: ["Nous ne conservons que ce dont l'application a besoin pour fonctionner :"],
        list: [
          "Votre compte : adresse e-mail, nom facultatif, langue, devise par défaut et votre mot de passe sous forme d'empreinte à sens unique (nous ne pouvons jamais le lire).",
          "Ce que vous saisissez dans les outils : par exemple comptes, catégories, transactions, budgets, objectifs, paiements récurrents et taux de change que vous définissez.",
          "Données de sécurité : les sessions de connexion de vos appareils, avec l'adresse IP et le nom du navigateur, pour protéger votre compte et vous permettre de vous déconnecter.",
          "Journaux techniques : journaux de requêtes avec un identifiant aléatoire et, si le suivi des erreurs est activé, des rapports d'erreur. Nous retirons les informations personnelles (e-mails, mots de passe) des rapports avant qu'ils quittent nos serveurs.",
        ],
      },
      {
        heading: "Pourquoi nous les utilisons",
        body: [
          "Pour fournir le service demandé, le sécuriser, vous envoyer les codes de vérification que vous demandez, et corriger les bugs. Nous ne vendons pas vos données, n'affichons pas de publicité et ne construisons pas de profils sur vous.",
        ],
      },
      {
        heading: "Cookies",
        body: [
          "Nous n'utilisons que les cookies nécessaires au fonctionnement : ceux qui vous gardent connecté (les scripts de la page ne peuvent pas les lire) et vos choix de langue et de thème. Il n'y a aucun cookie publicitaire ni de suivi.",
        ],
      },
      {
        heading: "Qui d'autre traite vos données",
        body: [
          "Certaines entreprises traitent des données pour nous, uniquement pour leur part du service :",
        ],
        list: [
          "Vercel, qui héberge le site et l'API.",
          "Neon, qui héberge la base de données.",
          "Un fournisseur d'envoi d'e-mails, qui vous transmet les codes de vérification.",
          "Sentry, seulement si le suivi des erreurs est activé, qui reçoit des rapports d'erreur nettoyés.",
        ],
      },
      {
        heading: "Où elles sont stockées",
        body: [
          "Ces prestataires peuvent utiliser des serveurs situés hors de votre pays. Nous choisissons des prestataires reconnus et ne partageons pas vos données avec d'autres, sauf si la loi l'exige.",
        ],
      },
      {
        heading: "Combien de temps nous les gardons",
        body: [
          "Nous gardons vos données tant que votre compte existe. Quand vous supprimez les données d'un outil, elles sont effacées après un délai de " +
            graceDays +
            " jours, pour vous laisser changer d'avis. Quand vous supprimez votre compte, votre profil et tout le contenu de chaque outil sont effacés immédiatement.",
          "Nos sauvegardes automatiques de la base sont chiffrées et expirent après " +
            backupDays +
            " jours : un compte supprimé peut donc subsister dans une ancienne sauvegarde jusqu'à cette échéance. Les sauvegardes ne servent qu'à se remettre d'un sinistre.",
        ],
      },
      {
        heading: "Vos droits",
        body: ["Vous pouvez, à tout moment et gratuitement :"],
        list: [
          "Télécharger une copie de vos données : Réglages > Compte > Télécharger mes données.",
          "Corriger vos informations : Réglages > Profil.",
          "Supprimer les données d'un outil ou tout votre compte : Réglages.",
          "Nous poser une question, vous opposer à un usage de vos données ou nous adresser une réclamation : écrivez à l'adresse de contact ci-dessous. Si vous n'êtes pas satisfait, vous pouvez aussi saisir l'autorité de protection des données de votre pays.",
        ],
      },
      {
        heading: "Sécurité",
        body: [
          "Les connexions utilisent HTTPS, les mots de passe sont hachés, les sessions peuvent être révoquées et les sauvegardes sont chiffrées. Aucun service n'est parfaitement sûr : choisissez un mot de passe fort et unique.",
        ],
      },
      {
        heading: "Enfants",
        body: [
          "LifeOS n'est pas destiné aux enfants de moins de 16 ans et nous ne collectons pas sciemment leurs données.",
        ],
      },
      {
        heading: "Modifications",
        body: [
          "Si nous modifions cette politique de façon importante, nous mettrons à jour la date de cette page et, pour les changements majeurs, vous préviendrons dans l'application.",
        ],
      },
    ],
  },
  terms: {
    title: "Conditions d'utilisation",
    intro:
      "En créant un compte ou en utilisant LifeOS, vous acceptez ces conditions. Si vous n'êtes pas d'accord, n'utilisez pas le service.",
    sections: [
      {
        heading: "Votre compte",
        body: [
          "Indiquez une vraie adresse e-mail à laquelle vous avez accès et gardez votre mot de passe en sécurité. Vous êtes responsable de ce qui se passe sous votre compte. Prévenez-nous vite si vous pensez que quelqu'un d'autre y a accès.",
        ],
      },
      {
        heading: "Utilisation acceptable",
        body: ["Merci de ne pas :"],
        list: [
          "enfreindre la loi ou utiliser LifeOS pour nuire à autrui ;",
          "essayer d'accéder aux données d'autres personnes, ou sonder, attaquer ou surcharger le service ;",
          "contourner les limites (par exemple les limites de requêtes) ou automatiser des inscriptions ;",
          "envoyer des fichiers malveillants.",
        ],
      },
      {
        heading: "Vos données",
        body: [
          "Vos données vous appartiennent. Vous nous autorisez à les conserver et à les traiter uniquement pour faire fonctionner LifeOS pour vous. Vous pouvez les télécharger ou les supprimer à tout moment depuis les Réglages.",
        ],
      },
      {
        heading: "Pas un conseil financier",
        body: [
          "LifeOS est un outil de suivi. Les totaux, rapports et taux de change sont donnés à titre informatif, peuvent contenir des erreurs et ne constituent pas un conseil financier, fiscal ou juridique. Vérifiez vous-même les chiffres importants.",
        ],
      },
      {
        heading: "Disponibilité et évolutions",
        body: [
          "LifeOS est en développement actif. Nous pouvons modifier, ajouter ou retirer des fonctionnalités, et le service peut être indisponible par moments. Nous faisons des sauvegardes, mais ne pouvons pas promettre qu'aucune donnée ne sera jamais perdue : téléchargez vos données de temps en temps.",
        ],
      },
      {
        heading: "Fin de l'utilisation",
        body: [
          "Vous pouvez supprimer votre compte à tout moment. Nous pouvons suspendre ou fermer les comptes qui enfreignent ces conditions ou mettent le service ou les autres utilisateurs en danger.",
        ],
      },
      {
        heading: "Responsabilité",
        body: [
          "LifeOS est fourni tel quel, dans la mesure permise par la loi. Nous ne sommes pas responsables des pertes liées à son utilisation, par exemple des décisions prises à partir de ses chiffres. Rien ici ne limite les droits ou la responsabilité que la loi ne nous permet pas de limiter.",
        ],
      },
      {
        heading: "Droit applicable",
        body: [
          "Ces conditions sont régies par le droit marocain, sans limiter les droits de consommateur dont vous bénéficiez là où vous vivez.",
        ],
      },
      {
        heading: "Modification des conditions",
        body: [
          "Nous pouvons mettre à jour ces conditions. La date de cette page indique la dernière version. Si vous continuez à utiliser LifeOS après un changement, vous acceptez les nouvelles conditions.",
        ],
      },
    ],
  },
});
