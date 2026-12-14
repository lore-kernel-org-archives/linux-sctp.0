Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258727;
	b=OWgdDd61DGK1Qa7WGAL27QYeMe2EF0pPAtuUFmFdpy/Vba9DA4d55GWiyGD9aAbQyI5J
	 jHYnSNyVCJ0VsrNeOJlDsbtaZl1uf2KFmxtbxHlOQDjCRCLZsa3OiP4fx1ObaCqncAGhC
	 HCeVdw09Q4vKUdvEeUc4hJexc9KswHQfpMegwUXk0V27j1Aqb3Aisu2E/HZxxcTWcldk4
	 NXRtRMq6B9RVBK7hlGckDtkitTkol0kTmY3DB53c9lG3r5q7wvzy5nVBHCZga4vrjpu+G
	 i8HqTN3lLb0Kob18g7hjSzHF9/cY3+X17KTSVAgvgvQGsbNCyXI0lBNjTqwrXqNHZdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258727;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=bV+lp+f3sOtrqxd/VbaDIcztHrvjeP/9G6xZwVnAjW82aSSKBunKO0tWDYKC8ZBib3TH
	 e1VQ4T658YShNf9y+GRcLG4LKnZPDsbd+zYL0GQjMeYDcK9+bubvCJ+NPxC4+57kbNfbJ
	 dxmTr0jWA5JH7frHTsFrxsYTiiQPvX8+qNpJsVEp8WHPqJrKs7GqOK9Us+T6/5I1pm4oV
	 7Yf8Vcmp9afRIGjRbdoax3o76MgcO1Gb8ROu/FVjO1IPqzLUdfPFurBvqE8HT27SJOV2w
	 3aLyQw5vI+i5KBOtXgGLniExv9GwvZJpc9I2h0vglFcBe7LSLw51J6JmUp/S9WyYDgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xjf6MD66;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80533606A31D;
	Mon, 14 Dec 2026 14:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xjf6MD66
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF3FD1F00936;
	Mon, 14 Dec 2026 14:32:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258727;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xjf6MD66gfoVUqRnsBPaSsi9ShGVplWlWh8AnsZ5/b8emSrtIhv1YgE1mmMwbMMDd
	 J9nptCrZwwQFRoCCMUnNDBZ6YNBlDJd8WjIt4qWWkhVFVFK63FbdfkoXfsF4Je7+OI
	 8aKByz2ry1T4YavcUjQEE9WgpY7jZQ9mxlOLmbV1P5sSOBJUa5QrQQaJtbyH0Idj2t
	 WO9BJMspneP1LvP6YQU/HzBSlvdk4R0nEpE7DoNphAd+q6u/Kp2HqzepSXH7o+vIiN
	 0Wkz5dX2HzAeMhRLIbEIbpeSMkptD1nMzJ7X1MjOd9j55iXVl36dHbbt7nniG6KoiO
	 Qmyisn7MKhePA==
From: netdev-bot+sinfo@kernel.org
To: Forest Huang <foresthhys@163.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
 Xin Long <lucien.xin@gmail.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, linux-sctp@vger.kernel.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH] sctp: validate flow labels on transmit
Date: Mon, 14 Dec 2026 14:32:06 +0000
Message-ID: <179725872617.3294.9533451338460051195@kernel.org>
In-Reply-To: <20261214142903.790373-1-foresthhys@163.com>
References: <20261214142903.790373-1-foresthhys@163.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
