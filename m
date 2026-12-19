Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797671853;
	b=Ocdg5jJ6Qio2ioMgLY4BWIt1/ESU7P5jIKkhREA0UtfXy0x0DtJTMaAdeeEBpqn+g1ON
	 ELzY0UtnCD7KisLvduMOMdWzfTouCUqT744bNe3O2ySXiHw9v9udM2P8wQrLtu1VqwQsN
	 WxIQ5gKxqzX+3u4sE5dmLmErj3yxfUSugpFT4poItb+mN6jn+JuTGL077QvG5p5XGaNcd
	 5esSYzIa7RV3czULGDZzbisDZkSJYaCm6ksn59BgxLISSMnm3G8Wl0Fsm20uAxcVfCj5v
	 q78M0iPRWXrjOt4/G+Gku+jUnQYkwIV3q4nJcIqBOmqk+to+Yf7Qm+42W75az23qTFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=u357tYwKOv17L3/FzBcSnn6L5GVKtFMbu0oQInqc83E=;
	b=cWA1nr3li5Fw37+nXd71D/yWI6qdRYShHquxF+am60Km8NweTI3jHfMX75Nn1mS7u/fC
	 5kY07usSKTAMBYWgZLwR3cOlk9SF+sY02Bb1xNTb2LB3RR7vh0IPj5iwBGuT2/D77nmk7
	 vda77TIAzVqgtPR9dgak0acjY8/mBxCV1YyjUOzL/dN4SDvo+BMewy0P9egPz4EK0rbsH
	 SnSHthRRMJlK8oA3NQPGVci/w0Ma4mhQ+SJirAB3Wo30ZOF1QM83SOjkB4Z5cooCbbWMz
	 OVJw82VG8lWGqSCgxqeHgtUe0nsOp4UcU3XpvDyPkiTbj6+9sWtIbr7FAqcImJwlwvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQhU0eCs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A368606A332
	for <linux-sctp@vger.kernel.org>; Sat, 19 Dec 2026 09:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A368606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQhU0eCs
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7d1c50fddso5236097b3.0
        for <linux-sctp@vger.kernel.org>; Sat, 19 Dec 2026 01:17:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797671852; cv=none;
        d=google.com; s=arc-20260327;
        b=UZbgbUPugcjMIcv0bttTHfuRZLCXnr0GSkCPvo8zthW2M5rYerJKylyDTPMdN/k3iK
         p3IPGEQO+Bfx6YuYEWmFAIFbFm06f5RyxxlrQZQuTDm8FoSTEjWdVi/Dm88+YVJ3gxqN
         gxmyzN3NgLcW4x/3sZgnBLdH+mT1kvsNsaaCxkixYXyxTYeobLnLzS2NmKyJXT/vvscz
         w2uBm9lJ6IyJYX+Yvgk7xsI7K/QMr5Y3fPEkTrvvqZb0ZlP1kSO8/6xNhv8uiyQDACXB
         mTWI3qOIoqGqNi4im0czoIi+ca31sXJ+cVUZZS2QNJ8rKyK9seowRYBsIgyk3flLGjMJ
         N9Yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=u357tYwKOv17L3/FzBcSnn6L5GVKtFMbu0oQInqc83E=;
        fh=0uZH1/ZtW0sNJh0W0gu5lozN4a+v2e/hvsbFoVFIyV8=;
        b=dFqD36HvcQnCxjk9oftPYfTBxNJXVEizSzQnrfaq1x+Lz00vk+91m/9lqn8apxZzVM
         ExFMSfNAfaO1jrQp+qL69T5k+QbeVcQkYl9F04rZEZMEunXVZ7KgRLsnJe4LaQd/s2ni
         /b/xZt7Etmp8UWwAVZ9dPn4Nb4mRcHobyr8LBNC4MfimXKbOHg57HSsLN76EwG7yIrr/
         jKxvElms/9MRtslE+9vIRolRzlUDxvE7eQF3friBUWHX/zFvbRDmvhaxkRJ7dx5yKNE0
         TH4+JkPSkFELhPbQeC9MzVKvnjB9a1sKyv4G5xQARXOng3n4r9gFIFs/2lB6SYQkd0Vb
         EdIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797671852; x=1798276652; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u357tYwKOv17L3/FzBcSnn6L5GVKtFMbu0oQInqc83E=;
        b=pQhU0eCsoRw3vb7Yf+bwEM+IAnxuQeJA/VCJWPDNQdxAjZZhcO2RsveijFeeUOlm1x
         h17RFCA1+pIjtqUEyE8gFeCiBc8/5N50Vuo+DHFo9kTlHhTnRQncgzxmNm5tIPmQZJV6
         JmJ5S1j3Hz4DwaAH3Hcu1PmufMqL0D6/soBr46APThgTAczdM4y1L8bZRCAvnOde5u7v
         wXsPQaIr3f20GYR4v34s0UnsuMa5atp51ZsLDznH5AgnNwmMG98Nc2S7SLrXo6h+VfCe
         OLAXY21wymHrmrUr/0Ze+fwX7diCS+RaUZBO4FhjLwk2CJ4JYaKXo5+v3bfcLT0/y2yS
         rDaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797671852; x=1798276652;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u357tYwKOv17L3/FzBcSnn6L5GVKtFMbu0oQInqc83E=;
        b=bHqZ4IbOjvQUkhfKitRr+Zv+Wapq5ggtvo+/mProM2pXkoy1kKDl09eXRnocmWs2y9
         iDCDIwjptR8wXRIG4Ccn7sfIgJNKmHW1+oyVY5nim9pExOmQaEHmPxOzMDmqrGNlWLQ7
         A1K5yHem34GfLXDpkzj/c/mr0EehtM6ToortxLNorlBx85grCfmAnfVkTtrMOMg5VylR
         ORpprPQw8tDp3RMfr6yKrWmT+dzGMtqAx2DniFytdE0wLlWwfo8rjalJzIVFc3mGd48F
         GYwgv+bB4H8e0vbEVVm8l12/JiDDuTEKqr+mNUE0rMnXQpHeds408s8lLW0UWk0b1S7k
         IUDA==
X-Forwarded-Encrypted: i=1; AL+hErG8kBwqhBQ62/Ndad/OhSC43Qc7AU0aU3wI16/SeN8LYwtfzgBQneCltdiQTwcrBNeL9p1HhoDRHyQz@vger.kernel.org
X-Gm-Message-State: AB4q+uF23uZ0K5jQ0mD3QZMhR19yziKnsIBKs7f1/Mv4bdmVTmW7HNHj
	S95dMx6TIOTauCVfejhrZTDzA5H96B63JrRW1hTBXldtGqFZjn16qY4FbOvEnc07cvH0Ef0TZDx
	XnT5lIZlqa3ILaVsZhorOqQH+D7/SSdw=
X-Gm-Gg: AZFdTZeUMjaxvB5UWGV+TcdFIQjPskibs1tQNK87k1AFZ0ds3CJvasVJkK0Go+fH13p
	vU8hGSzjr4WKdMQA/jvKLzHEELoBgDecYQy+RZowyEKyIvAmAeNM2dTODV25xh34SJ9+tSlW87v
	ZRmzNrHnAoDIE3VxbfFfVFEjqYXK76T07bmxY6mZE5gV0bkHHlksz98hgcL9/JsL9aFem4e9OHk
	NEJJB9e45Z+xUsEBbkcqFGzIhwb/EMqk8r14QhdQrCyLRexdSYIXSj28KkZMuvp68y1qQULxYbd
	sK41/NxMilMaRqFw5u8H/+K5XPo7VD4nAVqT+kyztb97qMKxQKOrUwvZ9B0YGob9JvTdAw7jp8P
	Mp/mHIV9n+se68sNkcMz3kDb40h5ZGs3q6DOHHdBFb/lhPdImrpySxiyYe7KL+EyLpCO+ZCs+Ri
	fmzn2Y
X-Received: by 2002:a05:690c:f8d:b0:8b5:6e9:2175 with SMTP id
 00721157ae682-8b8e33c2b07mr5081477b3.33.1797671852219; Sat, 19 Dec 2026
 01:17:32 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044738.3926117-1-l1za0.sec@gmail.com> <179765572588.382735.10520326073756202851@kernel.org>
In-Reply-To: <179765572588.382735.10520326073756202851@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 17:17:18 +0800
X-Gm-Features: Aa3M54oghxdKWKC-6PU8nXfa8Lx9FmvCeShVNSGzOI-q2gBIlW_fOpzd76McjFM
Message-ID: <CAAwbnpfQzH6Xt2M31xgR9D2fqYTUE4a9yrnUrpwoqj-VorW7+w@mail.gmail.com>
Subject: Re: [PATCH] sctp: include the last complete chunk header in OOTB scan
To: netdev-bot+sinfo@kernel.org
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:48=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrot=
e:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Hi,

The issue was identified by a tool developed by our research group.
The tool combines static analysis with LLM-based analysis to identify
potential bugs in Linux kernel drivers.

These issues were identified through analysis only and have not been
triggered or reproduced at runtime. Therefore, we do not have runtime
symptoms or corresponding kernel logs to report.

Best regards,
Haocheng, Yihe
