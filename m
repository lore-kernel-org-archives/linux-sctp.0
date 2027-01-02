Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798849520;
	b=OC/uUDE87EEi13SGgrmX8KR7PjnIwGwSyEKIfYoqoiV5AlVdxAovvkBigZKPT1MWHLcR
	 /sAWGw4OLp0oWwuYJC0XAvJUl+9TjznSuA3qcwZCPSfpJjR07lULM8oUXqUOu7zJzBs+/
	 TN3+pytpc02m5AAQpxN1X3pnKlDIahalwO25JK7QPKovJIjQCfXHEbYha+ehqF2vrBL/q
	 JxlhY+6VOj3OEla3ooqg/jyHR76L/5wEhFFgB68SmANJpLFUSGyb53kmSptEMGz9sBQ8c
	 m6TjLQ1ES+4Z9U102HQvNPJQtnzlHug/OMGUOdcRguuTWGMby5QqYqivDK0r/59yu2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798849520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=v3FgacaE2KTlqAjFwY/oWgsNblxelEn3XklybHQNnhg=;
	b=tJIi7l45Y/ZyraljNbP/5XFMLtcO9P8BLs5IB8fkgK7DflzY3kjDUn3P+tNtdqtJXDJI
	 KuDAAzhDUNKt6tiCT8ySctwBTfOLepxOX4CN+wdDHzvAs+SajdpBBXv/6JhqdPUy026A0
	 +qUnV67T2A9hsg3f+dRYkxTajKw/a0YI1gm8ZMh93eMf4Osd2H/LkslE6KSCjK7TgAC8S
	 FAWDbsvoR74s567+SQxm2yRaEpoi7LzR+vulWme+gkfZMYttY/6JgivG2TmKtJbVxt2TY
	 YagGwtevTnw4PvYl3z2PUzS8NufBKbSARiB/jHrjNrFTzY5Oqum+bpT9OE6vMnejeIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSlbAav3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0178606A31F
	for <linux-sctp@vger.kernel.org>; Sat,  2 Jan 2027 00:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0178606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSlbAav3
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6e50dae8fe8so375951a12.1
        for <linux-sctp@vger.kernel.org>; Fri, 01 Jan 2027 16:25:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798849518; cv=none;
        d=google.com; s=arc-20260327;
        b=WWF0Zz7k5ZQ0CEp3DiOQBqPl3pTac8pj8UQRM6zumYKBvxxqOI3yHG+AbcZTHo3/Wu
         IPlTk+C10KN4bKMPChK5fif75/Nud5dLFJ0VtfTsR+pE1qbo6ieJA5xGIztz+Aq1ZwFR
         PtSBPJNytpZJbmK3lIWl6q3w+qlTjjO2H04hj9iZnXhAIDgy5WYFYtrlijjtHpoJJnry
         b1kTQU3FmOBDq8qA3jl2oOsWcH8EtzujIwX8jtynUl0ifEnKg8qjiJY70QjB3s7SPaUd
         /Kmp18BVonjh53sCyoo/SIk59uo0RydV2J5LUC7O4jCvPZ0+Ad7GRlo5bUYfC7baBypu
         uGLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=v3FgacaE2KTlqAjFwY/oWgsNblxelEn3XklybHQNnhg=;
        fh=DEeNXC0DQateqsEE9S9XFGJZGNhiYApuVRAQ7KpWKHk=;
        b=bA0ka1vxsnAgpKG5CBI6PKLIebvOZYeJE+jtylNyeoFSjAZEE9TjVf3mHoMPHNxOpZ
         GW9X5DeoeB2dQntFEbOQ33DHevRgrC128tIVG2Ay7waqoWAZ4cVz/GQ5biolvcRxLFrR
         bmXPXHDccxewuJR0c+iCByhpjTsIyGSz11i4jUkVv0Coq+p4802ExMbq0VPn8V69T7WG
         a5+smn6TETqECY1Cl/fjaOrq9ACIBzoi+OoHD94CEPY1zuD/NMcnqa2ple3uZeRKUzr5
         k728DmqAr1yOSL5Q0quAplu//rvvcZOzt+pM4lgLDdsjJZgq8xcHtGg9ZD3Yx1yLTyvU
         sAHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798849518; x=1799454318; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v3FgacaE2KTlqAjFwY/oWgsNblxelEn3XklybHQNnhg=;
        b=oSlbAav3McfzfAicYDNUSU+BRadYdJJ8udmI6xgSTq/cRuHutiadRgkhX+XVkvrxdM
         UGs04CJXCxppj9CNYf89uaG+kmEM/5EQXxgVz226OwWw84tEaSk4T540pROslXL1TyOI
         9rNt7pinH1lAkYqV8M+VywIzJIc90SpbJp8lG06KKcXeoLBjQLbTZ5xG+G3gGbXA0rYi
         Llg9FM7SwxgxF8jgAfKNjP65i1xGJ9QhnQNZVvnUi0FyAOUS6++0r5srF7L8wqHW1jcf
         4grvCIpKAqa/fTipV9s0MMQ238B6ZKCy4AgcrT+8VoRh/cszpCDIXU/Sz9/JcuN31yXE
         SNbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798849518; x=1799454318;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=v3FgacaE2KTlqAjFwY/oWgsNblxelEn3XklybHQNnhg=;
        b=tEwOtF8rDK3BJVGPE4OOisx7jeqCTP1WpfTksRKmj2lU55xyNdYBQYKuq2hi+zA/6s
         8ruDJE8AM5uo/qtfuw7Ag8vc3ls+YRKaElyG6LOklJR2lM+PmRvByQLW+3ZB0A40zqN/
         RwYj1SvJa/AF+JEEn8GMKR3Wdkx7rt3HbdlgGmk39tYvm1r7ZC1jypv2EO/bb1BVUM5P
         w6bV581lZ4pjCswmEYE8psmwyJq4O89SjScmYOf1cHzNPjhklpUqnTA3qOiB6Jq9itZM
         pby+p6Lt3OONFtt+QxiPGO0VimiMozKzl5dJgumfq+IeQAi0p76E0PXGD41/PA4JqLgN
         jIyA==
X-Gm-Message-State: AB4q+uE3k+K7fa1GnkOEdiQqIeHRtQpdfGwDljLdaY2ryESbuwFDVyN1
	IiXU3q89b4tp9kf6gCnatPLaYL2/Z4TAfD8+vic4IMdQ/UlW4T8QRp3roCvE65cdXnbqq+egrth
	9lktS3X0oHe/vMTK2bJ5b35hAZzsDYcg=
X-Gm-Gg: AZFdTZe6vEz46uSWZZc90DewipaJFterwM0iVR26XC2E6AAjkuRqsXJkAEOkLPJeICy
	8/6GTLS4qSF/NiwDZshHuK1qEZc6EIka62k15zRyoaJbVLDwyT3liUhs4vffG0Rj00VXYv67jMc
	IvRTasCelj4qeVxzl3SLUKXNZ3E8CHHKL+8OTtmM/MzblpX0cwSyVIsP9ApNdr4JhGp64ZrXKR4
	ZJcYFicw2IZCPFiYN+NkgXAVm+Uq3WQj2MmdotD2ppnLOmDhhOXAmqg2JpWesfgBv50m4HiyfAo
	OhFx1kFiwRnPU3/rCiRb2KoaIzxjK2vLo4fyV3zmLFyPQzi0hjd+ZBSxwWFTjz2E6ov9KWE9kH2
	YJK49XODcsm/gk+nriysSiMldP0WJchJP+o3jiAyQiaAQmzDlrNG7Z4YSFNYC3sN0og0BORb/J/
	nz526teN6GElhkF1AOf06HliPW5JWUv/AAf9hePA4WtT1nkYS1/xiOVylO4OOou1QIFegkykCr2
	sQc
X-Received: by 2002:a05:6402:1ed0:b0:6d6:8526:af20 with SMTP id
 4fb4d7f45d1cf-6d68526b0afmr12905087a12.16.1798849517637; Fri, 01 Jan 2027
 16:25:17 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jasmin Sehic <jasminsehic@gmail.com>
Date: Sat, 2 Jan 2027 08:25:05 +0800
X-Gm-Features: Aa3M54oGTFH6UiDU6ivykx3hmX3LrFcXswOpr6oZrTKsMhg5U_Y8Td5XgEujlNw
Message-ID: <CAENL-K4Hp=-FEVPXnU_itrYa4sBt7HzpGuY1vXJtQ_7vGbMUQQ@mail.gmail.com>
Subject: [SCTP] Question about I-DATA continuation FSN numbering and interoperability
To: marcelo.leitner@gmail.com, lucien.xin@gmail.com
Cc: linux-sctp@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I have been investigating an I-DATA interoperability issue between the
Linux kernel SCTP and usrsctp and would appreciate clarification on
the FSN numbering used by the Linux kernel implementation.

Observed behaviour

Using an unmodified upstream Linux 7.4 kernel, I reproduced a failure
where a native Linux SCTP server does not deliver a complete
fragmented I-DATA message sent by a usrsctp client.

The association is established successfully, and packet captures show
the complete fragmented message sequence. The B fragment is followed
by continuation fragments whose FSNs start at 1.

I reproduced this in multiple independent runs using a kernel built
from the official kernel.org source archive

Source-code observation

In net/sctp/stream_interleave.c, Linux appears to assign FSN 0 to the
first non-B I-DATA fragment in sctp_chunk_assign_mid(). The
receive-side sctp_intl_retrieve_ordered() logic also appears to expect
FSN 0 immediately after the B fragment.

RFC 8260 section 2.1 defines the B fragment as having an implicit FSN
of 0, which appears to make the first continuation FSN 1.

This seems to indicate a discrepancy between the Linux implementation
and the RFC.

Comparison with FreeBSD

I also examined the FreeBSD SCTP implementation. In
sys/netinet/sctp_indata.c function sctp_process_a_data_chunk() (I-DATA
receive and reassembly processing) the validation of the I-DATA
fragment sequence explicitly rejects FSN 0 on non-B fragments, with a
source comment explaining that the beginning fragment has FSN 0 and
subsequent middle/end fragments must not have FSN 0.

This appears consistent with the RFC 8260 interpretation and differs
from the Linux behavior described above.

Questions

1. Is the use of FSN 0 for the first non-B fragment intentional in
Linux, or is this an implementation error relative to RFC 8260?
2. Is there historical discussion or a design rationale explaining
this numbering convention?

The failure is reproducible with a single fragmented message.

Reproduction and evidence

The reproducer, kernel build instructions and supporting investigation
are available in:

https://github.com/jasminsehic/usrsctp/pull/72

Complete packet captures, decoded I-DATA fields and diagnostic
artifacts are available if useful.

I would appreciate confirmation of the intended FSN interpretation and
any advice regarding compatibility implications.

Regards,
Jasmin
