;; title: eight-ball-core
;; version: 1.0.0
;; summary: Core randomness engine that uses blockchain height to generate pseudo-random responses
;; description: Handles the core randomness generation and provides the main ask-question function

;; constants
(define-constant ERR-QUESTION-TOO-SHORT (err u200))
(define-constant ERR-QUESTION-TOO-LONG (err u201))
(define-constant MIN-QUESTION-LENGTH u1)
(define-constant MAX-QUESTION-LENGTH u200)

;; data vars
(define-data-var questions-asked uint u0)

;; public functions
(define-public (ask-question (question (string-ascii 200)))
    (let (
        (question-len (len question))
        (current-height stacks-block-height)
        (question-id (+ (var-get questions-asked) u1))
        (random-seed (+ current-height question-id))
        (response-id (mod random-seed u8))
    )
        ;; Validate question length
        (asserts! (>= question-len MIN-QUESTION-LENGTH) ERR-QUESTION-TOO-SHORT)
        (asserts! (<= question-len MAX-QUESTION-LENGTH) ERR-QUESTION-TOO-LONG)
        
        ;; Get response from buffer manager
        (let ((response-result (contract-call? .response-buffer-manager get-response response-id)))
            (match response-result
                success-response (begin
                    (var-set questions-asked question-id)
                    (ok {
                        question-id: question-id,
                        question: question,
                        response: success-response,
                        response-id: response-id,
                        block-height: current-height,
                        random-seed: random-seed
                    })
                )
                error (err u202)
            )
        )
    )
)

;; read only functions
(define-read-only (get-total-questions)
    (var-get questions-asked)
)

(define-read-only (generate-response-id)
    (let (
        (current-height stacks-block-height)
        (enhanced-seed (+ current-height (get-total-questions)))
    )
        (mod enhanced-seed u8)
    )
)