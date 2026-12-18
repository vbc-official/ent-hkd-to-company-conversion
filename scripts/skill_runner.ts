import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
  "id": "004",
  "slug": "ent-hkd-to-company-conversion",
  "title": "Chuyển đổi Hộ kinh doanh lên Doanh nghiệp (ưu đãi NQ 198/2025)",
  "description": "Hướng dẫn quy trình chuyển đổi Hộ kinh doanh thành doanh nghiệp (TNHH hoặc Cổ phần), xử lý chấm dứt mã số thuế HKD, kế thừa quyền nghĩa vụ và tận dụng gói ưu đãi thuế, lệ phí theo Nghị quyết 198/2025/QH15.",
  "category": "Pháp lý Doanh nghiệp & Đăng ký Kinh doanh",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Hồ sơ Hộ kinh doanh hiện tại",
      "detail": "Bản chính Giấy chứng nhận đăng ký Hộ kinh doanh, mã số thuế HKD và tình trạng nghĩa vụ thuế tại Chi cục Thuế."
    },
    {
      "field": "Loại hình doanh nghiệp đích",
      "detail": "Công ty TNHH 1TV (nếu giữ nguyên chủ hộ), TNHH 2TV trở lên hoặc Công ty Cổ phần (nếu thêm thành viên/cổ đông)."
    },
    {
      "field": "Danh sách thành viên/cổ đông",
      "detail": "CCCD của chủ hộ và các bên cùng góp vốn mới (nếu có), dự kiến vốn điều lệ và trụ sở."
    },
    {
      "field": "Tình trạng tài sản & lao động",
      "detail": "Danh mục hàng tồn kho, hóa đơn chưa sử dụng, hợp đồng thuê mặt bằng và lao động cần kế thừa."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Rà soát nghĩa vụ thuế và tài sản của Hộ kinh doanh",
      "actions": [
        "Kiểm tra tình trạng hoàn thành nghĩa vụ thuế, hóa đơn chứng từ của Hộ kinh doanh trước khi chuyển đổi.",
        "Lựa chọn loại hình doanh nghiệp phù hợp và xác định chủ sở hữu/thành viên góp vốn."
      ]
    },
    {
      "stepTitle": "Chuẩn bị hồ sơ chuyển đổi HKD lên Doanh nghiệp",
      "actions": [
        "Chuẩn bị bộ hồ sơ thành lập doanh nghiệp tương ứng với loại hình (TNHH 1TV/2TV hoặc Cổ phần).",
        "Đính kèm bản sao Giấy chứng nhận đăng ký Hộ kinh doanh và bản sao Giấy chứng nhận đăng ký thuế (nếu tách rời) theo quy định chuyển đổi."
      ]
    },
    {
      "stepTitle": "Nộp hồ sơ và nhận Giấy chứng nhận ĐKDN mới",
      "actions": [
        "Nộp hồ sơ trực tuyến tại Phòng Đăng ký kinh doanh nơi doanh nghiệp đặt trụ sở.",
        "Nhận Giấy chứng nhận ĐKDN; Phòng ĐKKD thông báo cho cơ quan đăng ký kinh doanh cấp dưới để thực hiện chấm dứt hoạt động HKD."
      ]
    },
    {
      "stepTitle": "Hoàn tất chấm dứt HKD và chuyển tiếp kế toán, hóa đơn",
      "actions": [
        "Thực hiện thủ tục hủy hóa đơn điện tử cũ của HKD (nếu có) và nộp hồ sơ quyết toán/chấm dứt hiệu lực mã số thuế HKD với cơ quan thuế.",
        "Đăng ký sử dụng hóa đơn điện tử, phần mềm kế toán cho doanh nghiệp mới thành lập."
      ]
    },
    {
      "stepTitle": "Áp dụng ưu đãi thuế và hỗ trợ theo Nghị quyết 198/2025/QH15",
      "actions": [
        "Kiểm tra điều kiện miễn thuế thu nhập doanh nghiệp (trong 03 năm đầu kể từ ngày cấp Giấy chứng nhận ĐKDN lần đầu cho DNNVV theo quy định hiện hành) và miễn lệ phí môn bài.",
        "Khai thác các gói hỗ trợ miễn phí nền tảng số, phần mềm kế toán dùng chung và tư vấn pháp lý dành cho doanh nghiệp chuyển đổi từ HKD."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc kế thừa: Doanh nghiệp chuyển đổi kế thừa toàn bộ quyền và lợi ích hợp pháp, chịu trách nhiệm về các khoản nợ (kể cả nợ thuế), hợp đồng lao động và các nghĩa vụ khác của Hộ kinh doanh.",
    "Điều kiện hưởng ưu đãi miễn thuế TNDN theo NQ 198/2025/QH15: Doanh nghiệp nhỏ và vừa đăng ký kinh doanh lần đầu (bao gồm trường hợp chuyển đổi từ HKD đáp ứng điều kiện pháp luật) không thuộc diện chia, tách, sáp nhập, hợp nhất từ doanh nghiệp đã có.",
    "Kể từ ngày doanh nghiệp được cấp Giấy chứng nhận ĐKDN, Hộ kinh doanh chấm dứt hoạt động."
  ],
  "pitfalls": [
    "Chưa xử lý dứt điểm nợ thuế khoán hoặc chưa chốt hóa đơn của Hộ kinh doanh dẫn đến vướng mắc khi mở mã số thuế doanh nghiệp mới.",
    "Nhầm lẫn hàng tồn kho của HKD tự động thành chi phí hợp lệ của công ty mới mà không lập biên bản bàn giao/chuyển giao tài sản hợp lệ.",
    "Không tách bạch tài khoản ngân hàng cá nhân của chủ hộ và tài khoản công ty mới sau khi chuyển đổi."
  ],
  "checklist": [
    "Bộ hồ sơ đăng ký thành lập doanh nghiệp chuyển đổi từ Hộ kinh doanh.",
    "Biên bản bàn giao tài sản, hàng tồn kho và lao động từ HKD sang Công ty.",
    "Checklist thủ tục khóa mã số thuế HKD và hủy hóa đơn cũ.",
    "Bảng tóm tắt điều kiện áp dụng ưu đãi thuế TNDN và lệ phí theo NQ 198/2025/QH15."
  ]
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
