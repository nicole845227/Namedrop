;; Namedrop - BNS Profile Card Contract
;; Allows users to create and update on-chain profile cards
;; linked to their STX address.

;; =====================
;; Constants
;; =====================

(define-constant CONTRACT-OWNER tx-sender)
(define-constant ERR-NOT-AUTHORIZED (err u100))
(define-constant ERR-PROFILE-NOT-FOUND (err u101))
(define-constant ERR-INVALID-INPUT (err u102))
(define-constant MAX-BIO-LENGTH u160)
(define-constant MAX-URL-LENGTH u100)
(define-constant MAX-TAG-LENGTH u32)

;; =====================
;; Data Maps & Vars
;; =====================

(define-map profiles
  { owner: principal }
  {
    bns-name:   (string-ascii 64),
    bio:        (string-utf8 160),
    avatar-url: (string-ascii 100),
    website:    (string-ascii 100),
    twitter:    (string-ascii 50),
    github:     (string-ascii 50),
    tag:        (string-ascii 32),
    created-at: uint,
    updated-at: uint
  }
)

(define-data-var total-profiles uint u0)

;; =====================
;; Public Functions
;; =====================

(define-public (create-profile
    (bns-name   (string-ascii 64))
    (bio        (string-utf8 160))
    (avatar-url (string-ascii 100))
    (website    (string-ascii 100))
    (twitter    (string-ascii 50))
    (github     (string-ascii 50))
    (tag        (string-ascii 32))
  )
  (begin
    (asserts! (> (len bns-name) u0) ERR-INVALID-INPUT)
    (asserts! (is-none (map-get? profiles { owner: tx-sender })) ERR-NOT-AUTHORIZED)
    (map-set profiles
      { owner: tx-sender }
      {
        bns-name:   bns-name,
        bio:        bio,
        avatar-url: avatar-url,
        website:    website,
        twitter:    twitter,
        github:     github,
        tag:        tag,
        created-at: block-height,
        updated-at: block-height
      }
    )
    (var-set total-profiles (+ (var-get total-profiles) u1))
    (ok true)
  )
)

(define-public (update-profile
    (bns-name   (string-ascii 64))
    (bio        (string-utf8 160))
    (avatar-url (string-ascii 100))
    (website    (string-ascii 100))
    (twitter    (string-ascii 50))
    (github     (string-ascii 50))
    (tag        (string-ascii 32))
  )
  (begin
    (asserts! (is-some (map-get? profiles { owner: tx-sender })) ERR-PROFILE-NOT-FOUND)
    (asserts! (> (len bns-name) u0) ERR-INVALID-INPUT)
    (map-set profiles
      { owner: tx-sender }
      {
        bns-name:   bns-name,
        bio:        bio,
        avatar-url: avatar-url,
        website:    website,
        twitter:    twitter,
        github:     github,
        tag:        tag,
        created-at: (get created-at (unwrap-panic (map-get? profiles { owner: tx-sender }))),
        updated-at: block-height
      }
    )
    (ok true)
  )
)

(define-public (delete-profile)
  (begin
    (asserts! (is-some (map-get? profiles { owner: tx-sender })) ERR-PROFILE-NOT-FOUND)
    (map-delete profiles { owner: tx-sender })
    (var-set total-profiles (- (var-get total-profiles) u1))
    (ok true)
  )
)

;; =====================
;; Read-Only Functions
;; =====================

(define-read-only (get-profile (owner principal))
  (map-get? profiles { owner: owner })
)

(define-read-only (profile-exists? (owner principal))
  (is-some (map-get? profiles { owner: owner }))
)

(define-read-only (get-total-profiles)
  (var-get total-profiles)
)