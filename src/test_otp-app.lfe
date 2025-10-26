(defmodule test_otp-app
  (behaviour application)
  ;; app implementation
  (export
   (start 2)
   (stop 1)))

;;; --------------------------
;;; application implementation
;;; --------------------------

(defun start (_type _args)
  (logger:set_application_level 'test_otp 'all)
  (logger:info "Starting test_otp application ...")
  (test_otp-sup:start_link))

(defun stop (_state)
  (test_otp-sup:stop)
  'ok)
