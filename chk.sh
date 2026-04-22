#!/bin/sh

enum_chk() {
	python3 \
		-m asn1tools \
		convert \
		-i jer \
		-o der \
		./severity.asn \
		SeverityEnum \
		$(echo '"error"' | xxd -ps) |
		xxd -r -ps |
		fq -d asn1_ber
}

enum2choice() {
	local severity
	severity=${1:-0}
	readonly severity

	echo severity: ${severity}
	node enum2choice.mjs "${severity}" |
		xxd -ps |
		python3 \
			-m asn1tools \
			convert \
			-i der \
			-o jer \
			./severity.asn \
			SeverityChoice \
			- |
		jq -c
	echo
}

#enum_chk

enum2choice 0
enum2choice 1
enum2choice 5
enum2choice 9
enum2choice 13
enum2choice 17
enum2choice 21
